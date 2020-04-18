From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/grub: support initrd secrets
Date: Sat, 18 Apr 2020 22:27:52 +0000
Message-ID: <85418.c615964260@nixpkgs.nixlore.dev>
In-Reply-To: <85418@nixpkgs.nixlore.dev>
References: <85418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85418#issuecomment-615964260
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One disadvantage of removing support for `extraInitrd` immediately is that I guess it will immediately break boots of all old generations that use it as soon as you perform a rebuild, so you can't roll back if you mess up migration to initrd secrets.
