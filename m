From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] programs/bash: install nix-bash-completions if completion is enabled
Date: Thu, 01 Mar 2018 10:20:44 +0000
Message-ID: <36136.c369546143@nixpkgs.nixlore.dev>
In-Reply-To: <36136@nixpkgs.nixlore.dev>
References: <36136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36136#issuecomment-369546143
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 `programs.bash.enableCompletion` is false by default, and it doesn't look like it's turned on explicitly in any of the cd configs.

I agree that it would be good to turn it on for the cd.
