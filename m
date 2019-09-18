From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Node.js 11 is EOL
Date: Wed, 18 Sep 2019 04:44:00 +0000
Message-ID: <69008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69008
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
nodejs 11 has reached EOL on June 1, 2019 https://github.com/nodejs/Release

**To Reproduce**
master branch as of 2019-09-17 (651cd75f6ce60c9a828c0827e838baee2629674d).

packages affected:
+ `nim`
+ `sourcehut`

**Expected behavior**
Remove 
+ `nodejs-11_x`
+ `nodejs-slim-11_x`

cc: @goibhniu @gilligan @cko

---
GitHub: https://github.com/NixOS/nixpkgs/issues/69008
