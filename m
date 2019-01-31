From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: expose list of additional modules
Date: Thu, 31 Jan 2019 00:14:40 +0000
Message-ID: <53897.c459163518@nixpkgs.nixlore.dev>
In-Reply-To: <53897@nixpkgs.nixlore.dev>
References: <53897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53897#issuecomment-459163518
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> pkg.nginxStable.passthru.modules ++ [ pkgs.nginxModules.ipscrub ];

btw, you don't need that `.passthru` word. `pkg.nginxStable.modules` should work as well.
