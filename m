From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The hydra module in Nixpkgs doesn't honor the "port" option
Date: Thu, 23 Jun 2016 16:20:38 +0000
Message-ID: <16074.c228103633@nixpkgs.nixlore.dev>
In-Reply-To: <16074@nixpkgs.nixlore.dev>
References: <16074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16074#issuecomment-228103633
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@spinus we can't backport this to hydra repo as it's not using nixpkgs master. How this will be fixed in master, I don't know yet, I'll look into it tomorrow.
