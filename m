From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix makewrapper unsupported args
Date: Wed, 09 Aug 2017 16:42:23 +0000
Message-ID: <25185.c321312250@nixpkgs.nixlore.dev>
In-Reply-To: <25185@nixpkgs.nixlore.dev>
References: <25185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25185#issuecomment-321312250
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ahmedtd this happens when using `python.withPackages` prior to 4495bfe1382ea779f02996d0e18d25d892678e8c

=> `buildEnv` with a bad `makeWrapper` in `postInstall` should make this reproducible.
