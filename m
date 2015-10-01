From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pantheon-terminal: window-size not saved
Date: Thu, 01 Oct 2015 20:09:15 +0000
Message-ID: <10171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10171
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ pantheon-terminal 
[_LOG_LEVEL_INFO 22:05:38.383910] Application.vala:153: Terminal version: 0.3.1.3
[_LOG_LEVEL_INFO 22:05:38.383989] Application.vala:155: Kernel version: 3.18.21
[_LOG_LEVEL_INFO 22:05:38.387631] [GLib-GIO] Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
[_LOG_LEVEL_WARN 22:05:38.387856] [GLib-GObject] The property GSettings:schema is deprecated and shouldn't be used anymore. It will be removed in a future version.
[_LOG_LEVEL_DEBUG 22:05:38.387923] Settings.vala:158: Loading settings from schema 'org.pantheon.terminal.saved-state'
[_LOG_LEVEL_DEBUG 22:05:38.388443] Settings.vala:158: Loading settings from schema 'org.pantheon.terminal.settings'
[_LOG_LEVEL_WARN 22:05:38.709549] Error retrieving accessibility bus address: org.freedesktop.DBus.Error.ServiceUnknown: The name org.a11y.Bus was not provided by any .service files
```

cc @ollieh

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10171
