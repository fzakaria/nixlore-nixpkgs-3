From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cataclysm-dda-git: init at 2017-07-12
Date: Tue, 12 Jul 2016 14:13:58 +0000
Message-ID: <16683.c232060240@nixpkgs.nixlore.dev>
In-Reply-To: <16683@nixpkgs.nixlore.dev>
References: <16683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16683#issuecomment-232060240
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tested this with `useSandbox` and everything works fine.
I think it's ok for it to be a separate nix expression: many packages are doing it this way. I don't know about LTO.
