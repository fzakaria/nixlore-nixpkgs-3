From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bees: init at 0.6.1; nixos/modules: services.bees init
Date: Thu, 22 Nov 2018 20:52:58 +0000
Message-ID: <48423.c441118514@nixpkgs.nixlore.dev>
In-Reply-To: <48423@nixpkgs.nixlore.dev>
References: <48423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48423#issuecomment-441118514
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Unfortunately, it looks like historical `beesd.conf.example` files did indeed depend on being able to use shell arithmetic inside the configuration.
>
>It's not as strong as `nsjail`, but I think we can get away with `bash -r` here (with a PATH that doesn't allow any external executables to be invoked).

No grep/awk/bc/sed magic, at least?
