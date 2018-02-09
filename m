From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vswitches : Fix vswitch-netdev.service going down just after startup
Date: Fri, 09 Feb 2018 17:03:56 +0000
Message-ID: <34586.c364494294@nixpkgs.nixlore.dev>
In-Reply-To: <34586@nixpkgs.nixlore.dev>
References: <34586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34586#issuecomment-364494294
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we have to switch to `Requires=` instead of `BindsTo`? I am not sure 100% sure, what the downside of that would be.
