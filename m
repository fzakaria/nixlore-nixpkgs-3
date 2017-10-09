From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aspell: added new patch data-dirs-from-nix-profiles.patch
Date: Mon, 09 Oct 2017 16:34:23 +0000
Message-ID: <30234.r68041764@nixpkgs.nixlore.dev>
In-Reply-To: <30234@nixpkgs.nixlore.dev>
References: <30234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30234#pullrequestreview-68041764
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> I have looked on `aspellWithDicts` derivation, but I don't think it could solve this problem.

It may be good to add a line in the header of the `aspellWithDicts` expression explaining this limitation.
