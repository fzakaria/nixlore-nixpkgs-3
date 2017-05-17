From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fish: source NixOS environment on non-login shells + source shell init on NixOS even when parent shell has done so
Date: Wed, 17 May 2017 21:56:00 +0000
Message-ID: <25835.c302242882@nixpkgs.nixlore.dev>
In-Reply-To: <25835@nixpkgs.nixlore.dev>
References: <25835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25835#issuecomment-302242882
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have just tested this: the problem with mosh and git-annex seems fixed but I'm not sure about environment.shellAliases because I have never used it. They are only loaded in a interactive shell, is that the intended behavior?
