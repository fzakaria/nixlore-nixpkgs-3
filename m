From: "immae" <immae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/httpd: modernize module standards
Date: Wed, 15 Apr 2020 07:11:56 +0000
Message-ID: <85043.c613859732@nixpkgs.nixlore.dev>
In-Reply-To: <85043@nixpkgs.nixlore.dev>
References: <85043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85043#issuecomment-613859732
X-GitHub-Login: immae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @immae I've now tried out a few different common `cgi` setups and they are running fine without a `root` main process. I'm not convinced a `keepRoot` option is a good idea as it **really** encourages users to develop web applications and software in a way that even upstream has declared as "legacy".

Ah, if upstream considers it legacy then my suggestion is not relevant actually :)
