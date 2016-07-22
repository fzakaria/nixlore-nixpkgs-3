From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] new package: evilwm-1.1.1
Date: Fri, 22 Jul 2016 10:11:25 +0000
Message-ID: <17104.c234507374@nixpkgs.nixlore.dev>
In-Reply-To: <17104@nixpkgs.nixlore.dev>
References: <17104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17104#issuecomment-234507374
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@amiloradovsky see https://hydra.nixos.org/build/37761283; dwm built fine on darwin just a few days ago and the current failure is caused by a problem with the build machine itself, I don't think changing the sed call will fix that.
