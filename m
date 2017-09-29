From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Improved makeOverridable
Date: Fri, 29 Sep 2017 13:16:48 +0000
Message-ID: <27319.c333123366@nixpkgs.nixlore.dev>
In-Reply-To: <27319@nixpkgs.nixlore.dev>
References: <27319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27319#issuecomment-333123366
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fair. I understand that this change was complicated. But this still leaves us with issues like #26561. `extend` is supposed to be a fundamental way to mess with `haskellPackages`, but it's just broken. What is the correct solution for that? How else do we solve all the various problems outlined in this discussion?
