From: "mkaito" <mkaito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oauth2_proxy: Handle attributes being derivations
Date: Sun, 27 May 2018 11:01:12 +0000
Message-ID: <41098.c392322365@nixpkgs.nixlore.dev>
In-Reply-To: <41098@nixpkgs.nixlore.dev>
References: <41098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41098#issuecomment-392322365
X-GitHub-Login: mkaito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using `toString` but apparently that's not quite the same as `${attr}`. I know this works because I'm already using it, but maybe someone has an opinion on it? I went with `toString` because it seemed more expressive to me in this case.
