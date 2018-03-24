From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Need to provide legacy version of Ant
Date: Sat, 24 Mar 2018 22:59:02 +0000
Message-ID: <37747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37747
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
We just updated Ant to 1.10.2 in #37238. This looks good but apparently breaks support for jdk<8 (we still have jdk7 in Nixpkgs) Suggested attribute name would be something like ```ant_1_9```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37747
