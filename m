From: "zhenyavinogradov" <zhenyavinogradov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackages.Agda fails to build due to lifted version restrictions
Date: Tue, 01 Mar 2016 17:02:09 +0000
Message-ID: <13594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13594
X-GitHub-Login: zhenyavinogradov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Log: http://hydra.nixos.org/build/32250896/log/raw

I believe the problem is that Agda 2.4.2.5 requires unordered-containers < 0.2.6: https://github.com/fpco/stackage/issues/1222#issuecomment-184022870

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13594
