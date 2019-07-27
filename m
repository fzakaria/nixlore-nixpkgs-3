From: "Luraktinus" <Luraktinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Teamspeak crash when open options
Date: Sat, 27 Jul 2019 22:02:25 +0000
Message-ID: <65481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65481
X-GitHub-Login: Luraktinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
If i open the options, it crashes.

**To Reproduce**
Steps to reproduce the behavior:
1. open teamspeak (ts3client)
2. open the options

**Expected behavior**
i want to see the options

**TerminalOutput**
'''
QMetaObject::connectSlotsByName: No matching signal for on_queued_open_dialog()
QMetaObject::connectSlotsByName: No matching signal for on_account_created(QString,QString)
QLayout: Attempting to add QLayout "" to ProfileManager "", which already has a layout
QLayout: Attempting to add QLayout "" to ProfileManager "", which already has a layout
QLayout: Attempting to add QLayout "" to ProfileManager "", which already has a layout
[0727/235810.228865:WARNING:stack_trace_posix.cc(699)] Failed to open file: /home/lue/#5126273 (deleted)
  Error: No such file or directory
QPaintDevice: Cannot destroy paint device that is being painted
Received signal 11 SEGV_MAPERR 000000000018
Segmentation fault
'''

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.61, NixOS, 19.03.173189.bdebbbe9598 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.173189.bdebbbe9598"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/65481
