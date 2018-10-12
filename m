From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nheko: mark as insecure
Date: Fri, 12 Oct 2018 19:33:11 +0000
Message-ID: <48280.c429437857@nixpkgs.nixlore.dev>
In-Reply-To: <48280@nixpkgs.nixlore.dev>
References: <48280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48280#issuecomment-429437857
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

backported in 14bb2f42bf7a74bd3ef3a17f7039d9e88e3ada4b. 

@Ekleog in most cases there's no need to open a separate PR for backporting, just mention in your PR against `master` that it needs to be backported.  We prefer to backport using `git cherry-pick -x` to retain a reference to the original commit for easier tracking of changes.
