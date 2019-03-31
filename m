From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Declarative cups configuration
Date: Sun, 31 Mar 2019 14:22:32 +0000
Message-ID: <52776.c478346331@nixpkgs.nixlore.dev>
In-Reply-To: <52776@nixpkgs.nixlore.dev>
References: <52776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52776#issuecomment-478346331
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I just stumbled over this issue by accident and realized I'm using something similar in my machines own printing config. So I'm thinking it might help you if I'd share this code with you.

[printing.nix.txt](https://github.com/NixOS/nixpkgs/files/3026683/printing.nix.txt)

Sorry for just dumping this file here. I've been planning to clean it up and suggest my module via a pull-request on its own, but I haven't found the time to do so yet. Still, I hope my module contains some usable ideas towards declarative printer config (e.g. set options, and check that each declared printer has its backend and ppd file installed).
