From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] system-config-printer: 1.5.11 -> 1.5.12
Date: Fri, 11 Oct 2019 19:49:43 +0000
Message-ID: <70931.r300894285@nixpkgs.nixlore.dev>
In-Reply-To: <70931@nixpkgs.nixlore.dev>
References: <70931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70931#pullrequestreview-300894285
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Can we update the `homepage` and document the source url change (in commit message)?
And what purpose can adding packagekit support be in nixos? I'm not sure it looks like it needs it as a buildtime dependency 
* https://github.com/OpenPrinting/system-config-printer/blob/4fd9952fe83757a8592d4e07848367930a4888db/ppdsloader.py#L216
