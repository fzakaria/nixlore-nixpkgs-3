From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Terraform tests seem super flaky
Date: Tue, 11 Apr 2017 20:45:37 +0000
Message-ID: <24833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24833
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All sorts of our evaluations are getting failed terraform builds on all platforms. See for example http://hydra.nixos.org/eval/1347513?filter=terraform&compare=1347493&full=.

@zimbatm recently removed some of the tests but I don't think they're enough, since the failure above is a different set.

cc @shlevy @peterhoeg 

Those of you who have looked into the flaky tests, do you know if upstream is aware of them?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24833
