From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] jitsi: fix the run script to work when installed via systemPackages
Date: Wed, 09 Sep 2015 16:49:52 +0000
Message-ID: <9754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9754
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise, the wrong directory is changed into, and trying to start Jitsi gives:

```
$ jitsi
Error: Could not find or load main class net.java.sip.communicator.launcher.SIPCommunicator
```

(After this, I hit #3482.)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9754
base-commit: 6727f767395b8da7700bc56694a51e13e7f07144
