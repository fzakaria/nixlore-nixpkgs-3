From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VUE is slower/buggier with openjdk8.jre, as compared to oraclejre8
Date: Tue, 26 Apr 2016 10:45:46 +0000
Message-ID: <14998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14998
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`vue` is  slower and with the default JRE (which is `openjdk8.jre`), as compared to `oraclejre8`.
1. The speed differences manifest themselves with larger diagrams.
2. The font rendering / box sizing is systematically wrong with openjdk.

I understand that the Oracle option requires a clickthrough.  Shouldn't we think of what  can be done to improve the end user experience?

Warning the user, that VUE is less practical with openjdk?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14998
