From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs.boost: 1.59 -> 1.60
Date: Tue, 29 Dec 2015 09:14:35 +0000
Message-ID: <11878.c167753990@nixpkgs.nixlore.dev>
In-Reply-To: <11878@nixpkgs.nixlore.dev>
References: <11878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11878#issuecomment-167753990
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti Can hydra give me the set of packages that did build before this PR and do not anymore ? I can find the ”newly succeeding jobs”, the ”still failing jobs”, but not the newly failing ones (but I could have missed something). I have started to compare the outputs of `nix-env -qaP --store-path` before and after the boost update to see all the derivations that have been impacted and compare it to hydra output, but this will take some time.

I'm gonna be busy for the next few days, but I'll do that after (unless wants to do it faster).
