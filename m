From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot use httplib2 with ansible on darwin
Date: Fri, 30 Oct 2015 15:25:29 +0000
Message-ID: <10720.c152555408@nixpkgs.nixlore.dev>
In-Reply-To: <10720@nixpkgs.nixlore.dev>
References: <10720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10720#issuecomment-152555408
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-shell -p ansible --command "python -c 'import ansible; import httplib2'"` works for me
