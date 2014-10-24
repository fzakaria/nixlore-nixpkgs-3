From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add package: opencryptoki
Date: Fri, 24 Oct 2014 06:29:11 +0000
Message-ID: <4508.c60349493@nixpkgs.nixlore.dev>
In-Reply-To: <4508@nixpkgs.nixlore.dev>
References: <4508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4508#issuecomment-60349493
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, you're right, this hack won't work if the store is not under /nix/… as can happen with $HOME installs. @ts468 would you be able to look into removing that hack in favour of a more ‘proper’ fix?
