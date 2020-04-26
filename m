From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] khal: standardize derivation
Date: Sun, 26 Apr 2020 05:55:08 +0000
Message-ID: <85993.r400461996@nixpkgs.nixlore.dev>
In-Reply-To: <85993@nixpkgs.nixlore.dev>
References: <85993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85993#pullrequestreview-400461996
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

If they need to be used as libraries, add them there. If they're also used as applications, use `toPythonApplication` in `all-packages.nix`.
