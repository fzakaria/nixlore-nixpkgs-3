From: "husseinraoouf" <husseinraoouf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Open in Visual Studio Code doesn't work in pantheon
Date: Sat, 16 May 2020 18:05:33 +0000
Message-ID: <87948.c629685158@nixpkgs.nixlore.dev>
In-Reply-To: <87948@nixpkgs.nixlore.dev>
References: <87948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87948#issuecomment-629685158
X-GitHub-Login: husseinraoouf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I now know how to solve, we just need to add `%U` to the exec property in desktopItem in vscode derivation

I can do a pr for this if it is okay @eadwu @Synthetica9
