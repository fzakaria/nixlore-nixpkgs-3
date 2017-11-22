From: "LisannaAtHome" <LisannaAtHome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.nginx sometimes fails to restart correctly
Date: Wed, 22 Nov 2017 02:24:36 +0000
Message-ID: <31922.c346223893@nixpkgs.nixlore.dev>
In-Reply-To: <31922@nixpkgs.nixlore.dev>
References: <31922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31922#issuecomment-346223893
X-GitHub-Login: LisannaAtHome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nope, I'm an idiot, I had a competing nginx process from another container binding there.
