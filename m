From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Need help packaging ppxlib
Date: Sat, 30 Jun 2018 10:43:06 +0000
Message-ID: <42738.c401533081@nixpkgs.nixlore.dev>
In-Reply-To: <42738@nixpkgs.nixlore.dev>
References: <42738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42738#issuecomment-401533081
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah! Ah! Be careful indeed that Nix will trust the hash you give and if it has already downloaded it, it will not download it again, so when you copy a hash from somewhere else, do not forget to change at least one character.
