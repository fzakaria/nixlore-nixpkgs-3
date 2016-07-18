From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build node-webkit, electron from source
Date: Mon, 18 Jul 2016 19:18:31 +0000
Message-ID: <17073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17073
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both node-webkit and electron are just being downloaded from binary tarballs. It would be great if we could use the outputs of "chromium" to create a "chromiumcontent" output that could be used by these two frameworks as inputs.
## TODO
- [ ] package "chromiumcontent"
- [ ] move "node-webkit" to source based build
- [x] move "electron" to source based build #254423
- [ ] ~~move "atom" to source based build~~
- [ ] move "bracket" to source based build
- [ ] move "vscode" to source based build
## Related

issue #6689

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17073
