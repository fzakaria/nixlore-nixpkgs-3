From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/icingaweb2: Replace most options with toINI
Date: Sat, 23 Mar 2019 15:18:43 +0000
Message-ID: <57716.c475878011@nixpkgs.nixlore.dev>
In-Reply-To: <57716@nixpkgs.nixlore.dev>
References: <57716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57716#issuecomment-475878011
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see your point about passwordFile option. I suppose the other possibility would be to execute a script like this https://github.com/NixOS/nixpkgs/blob/60acee52231acdc0d5bb75f4e507dd24164d15d8/nixos/modules/services/misc/gitea.nix#L285 and then store the output file in a secure directory. Definitely more work, but worth it?
