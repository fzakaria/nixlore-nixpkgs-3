From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Better darwin support
Date: Fri, 10 Jan 2014 15:36:08 +0000
Message-ID: <1484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1484
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs is getting more and more users on darwin, and even more are leaving once they see how relatively poor our support is there. More likely than not, this could be _greatly_ improved between now and the second 2014 nixpkgs release, and I think now is the time to do it. This is a meta-issue for what we'll consider "feature-complete"; if you have something that really should be done please add it to the checklist or ask me to if you don't have permissions.
- [ ] [Purer darwin stdenv](https://github.com/NixOS/nixpkgs/issues/1485)
- [ ] [Investigate the possibility of different values of `system` on different OSX versions](https://github.com/NixOS/nixpkgs/issues/1486)

I've assigned this to myself, as I'm the only person I know for sure has easy access to a darwin machine with nix and knows the ecosystem well. PLEASE let me know if you can help out in any way! Especially if you are interested in taking the lead in this effort or in maintenance afterwards (though barring that I currently willing to maintain until future notice)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1484
