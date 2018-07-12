From: "uvNikita" <uvNikita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Prometheus 2.x support for 18.03
Date: Thu, 12 Jul 2018 14:33:39 +0000
Message-ID: <34166.c404533641@nixpkgs.nixlore.dev>
In-Reply-To: <34166@nixpkgs.nixlore.dev>
References: <34166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34166#issuecomment-404533641
X-GitHub-Login: uvNikita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bachp Thanks for fixing it. I probably missing something, but how to specify that I want to use Prometheus 2.0 in `services.prometheus`? I was trying to override `pkgs.prometheus`, but it doesn't look like `pkgs.prometheus_2` exists in nixpkgs at the moment. I'm using 18.03.
