From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Rework goPackages
Date: Thu, 09 Jun 2016 10:17:35 +0000
Message-ID: <16017.c224855149@nixpkgs.nixlore.dev>
In-Reply-To: <16017@nixpkgs.nixlore.dev>
References: <16017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16017#issuecomment-224855149
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure on `deps.json` structure. But if we agree that it's acceptable like it is, I can prepare updated `go2nix` to merge it as whole and refactor it later if needed.
One thing I'd like to have is a successful build on any CI. I don't know why travis is failing here :/ Can I use Hydra to make sure it wont brake master after merging?
I wasn't sure either if package in `all-packages` should be defined with all its outputs or only `bin` as it is for `goPackages` now?
