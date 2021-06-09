From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.limnoria: Add optional dependencies and enable tests
Date: Wed, 09 Jun 2021 10:56:43 +0000
Message-ID: <84989.c857597085@nixpkgs.nixlore.dev>
In-Reply-To: <84989@nixpkgs.nixlore.dev>
References: <84989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84989#issuecomment-857597085
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Heh, I can't find a Darwin machine to debug, so let's mark it as broken.
> 
> How do I do it? `meta.broken = !hostPlatform.isDarwin`?

You probably want to set meta.broken = stdenv.isDarwin if you want to mark it broken on darwin.
