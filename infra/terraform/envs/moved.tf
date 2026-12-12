# Chat, contact, and WAF gained count so a dev apply can retire them.
# Prod keeps count = 1. These moves adopt the existing modules at [0].
moved {
  from = module.chat
  to   = module.chat[0]
}

moved {
  from = module.contact
  to   = module.contact[0]
}

moved {
  from = module.waf
  to   = module.waf[0]
}
