From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Purer extensions interface for Nemo
Date: Sat, 07 Nov 2020 16:53:48 +0000
Message-ID: <78327.c723468373@nixpkgs.nixlore.dev>
In-Reply-To: <78327@nixpkgs.nixlore.dev>
References: <78327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78327#issuecomment-723468373
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > So installed extensions I guess will get linked at `/run/current-system/sw/lib/nemo/extensions-3.0`
> 
> How would this work on non-NixOS systems?

That wasn't the suggested solution but the status quo. Currently that will not work on any other platform but NixOS.
