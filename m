From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools: buildImage does not allow '/' in image name
Date: Tue, 09 Feb 2016 22:02:06 +0000
Message-ID: <12902.c182097599@nixpkgs.nixlore.dev>
In-Reply-To: <12902@nixpkgs.nixlore.dev>
References: <12902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12902#issuecomment-182097599
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current workaround is to simply not use full name in the expression, but use `docker tag` after `docker load` to fix the image name.
