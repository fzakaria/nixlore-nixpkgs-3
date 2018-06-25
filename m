From: "musteresel" <musteresel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: user not removed + home directory not created + NixOS confused
Date: Mon, 25 Jun 2018 00:28:07 +0000
Message-ID: <20406.c399801396@nixpkgs.nixlore.dev>
In-Reply-To: <20406@nixpkgs.nixlore.dev>
References: <20406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20406#issuecomment-399801396
X-GitHub-Login: musteresel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't investigate further than what I wrote above. I don't think it's too much of an issue, though this could be turned into a feature request for nixos to save the generated passwd file (and similar files) somewhere in the nix store (read only thus) and compare the actual passwd file to that in order to know which users had previously been defined.

Not sure if it's worth the effort, though.
