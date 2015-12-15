From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove PATH assumption from fhs-userenv.
Date: Tue, 15 Dec 2015 09:02:16 +0000
Message-ID: <11710.c164691998@nixpkgs.nixlore.dev>
In-Reply-To: <11710@nixpkgs.nixlore.dev>
References: <11710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11710#issuecomment-164691998
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no problem regarding the change but how have you encountered a problem?  `bash` should be called inside FHS sandbox and we have `bashInteractive` there as a base package (see https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/build-fhs-chrootenv/env.nix#L50).
