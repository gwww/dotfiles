exports.caffeine = function() {
  const type = "display"
  const awake = hs.power.isSleepPrevented(type)
  if (awake) {
    hs.power.allowSleep(type)
    hs.ui.alert("Sleepy").duration(3).show()
  } else {
    hs.power.preventSleep(type)
    hs.ui.alert("Staying AWAKE!").duration(3).show()
  }
}
