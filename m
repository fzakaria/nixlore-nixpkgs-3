From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Hydra] trunk-combined fails to evaluate
Date: Fri, 11 Jan 2019 22:29:25 +0000
Message-ID: <53751.c453677573@nixpkgs.nixlore.dev>
In-Reply-To: <53751@nixpkgs.nixlore.dev>
References: <53751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53751#issuecomment-453677573
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't seem like that's gone through either :-/ Seems like `hydra-eval-jobs` got killed, by the OOM killer maybe? The memory usage did peak at just over 11 GB when I ran the eval locally but I'm not sure what sort of machine / configuration is used by the nixos.org Hydra instance (or that much about Hydra itself).
