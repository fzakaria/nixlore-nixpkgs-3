From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nylas-mail-bin: drop package which is no longer supported upstream
Date: Sun, 11 Aug 2019 14:47:15 +0000
Message-ID: <66478.c520234021@nixpkgs.nixlore.dev>
In-Reply-To: <66478@nixpkgs.nixlore.dev>
References: <66478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66478#issuecomment-520234021
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I didn't bother putting in any release notes because the package seems to have been broken for some time man_shrugging

Sounds good @aanderse, can you add a `throw` to `aliases.nix`?
