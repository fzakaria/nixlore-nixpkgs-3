From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iceshelf: init at unstable-2019-07-03
Date: Sat, 06 Jul 2019 01:13:44 +0000
Message-ID: <64235.c508886629@nixpkgs.nixlore.dev>
In-Reply-To: <64235@nixpkgs.nixlore.dev>
References: <64235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64235#issuecomment-508886629
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would be better to just use `python3.pkgs` in the expression.
I don't think we lose anything by using `python3` by default since it's just an application.

Eventually we'll have to switch it over anyway.
