From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] ruby: update 2.3 series to 2.3.1
Date: Wed, 04 May 2016 09:33:26 +0000
Message-ID: <15181.c216811026@nixpkgs.nixlore.dev>
In-Reply-To: <15181@nixpkgs.nixlore.dev>
References: <15181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15181#issuecomment-216811026
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the comprehensive testing !

Some of the stuff is not building on hydra because either no meta.platforms has been set, or it's not targeting linux, or it's marked as broken or it's and unfree package that has restrictions on the download. nox-review unfortunately is not as sophisticated yet and also tries to build them.
