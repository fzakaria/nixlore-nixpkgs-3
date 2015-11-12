From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python scikitlearn: fails to build since openblas update
Date: Thu, 12 Nov 2015 12:33:31 +0000
Message-ID: <10983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10983
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since [openblas 2.14 -> 2.15](3d87c5f9c3104739c5c47c2d387101afba2b0089) scikitlearn [fails](http://hydra.nixos.org/build/27432158/nixlog/1/raw) with a segmentation fault. While I am not entirely sure it is due to openblas it seems the most likely cause. 

The log shows a failure with scikit-learn 0.17b1, the same occurs when using the final 0.17.0.  Upstream tests using Travis with openblas 2.14 that is provided via conda. 

Could the issue be on our side, or would this be an upstream issue? (None such issues reported there yet). 
Any ideas what is causing this? @ttuegel @datakurre

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10983
