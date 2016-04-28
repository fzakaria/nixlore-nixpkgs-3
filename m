From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Two slashes in URL which should be one slash
Date: Thu, 28 Apr 2016 03:20:23 +0000
Message-ID: <14948.c215299251@nixpkgs.nixlore.dev>
In-Reply-To: <14948@nixpkgs.nixlore.dev>
References: <14948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14948#issuecomment-215299251
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@0xABAB Could you submit a PR to fix https://github.com/NixOS/nix/blob/master/scripts/nix-channel.in#L134 in the double-slash case?
