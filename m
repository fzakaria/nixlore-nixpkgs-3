From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: picard broken at run-time: Could not find the Qt platform plugin "xcb" in ""
Date: Fri, 02 Aug 2019 08:17:58 +0000
Message-ID: <65776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65776
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~~
$ picard 
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
~~~

This is Nixpkgs `master` @ a8d45e7fc3656895fc26ff334055a8a27327f96f. Might be an issue similar to https://github.com/NixOS/nixpkgs/issues/42893. Note, however, that `picard` used to work just fine only a few weeks ago (0ad1b80a3b1536c4b373dd1b5fcf42a3e41bbbd8, for example).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/65776
