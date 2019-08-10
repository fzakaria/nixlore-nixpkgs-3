From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] make nixos.stateVersion mandatory
Date: Sat, 10 Aug 2019 12:38:42 +0000
Message-ID: <65314.c520145771@nixpkgs.nixlore.dev>
In-Reply-To: <65314@nixpkgs.nixlore.dev>
References: <65314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65314#issuecomment-520145771
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On second thought, yeah actually that doesn't sound half bad @oxij, having a warning copy-pasted to every module that uses `stateVersion` until the per-module version is implemented. It's the only solution that doesn't need new infrastructure (which would eventually have to be removed again).
