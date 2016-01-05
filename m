From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] linux: translate kernel config to structured config
Date: Tue, 05 Jan 2016 16:37:58 +0000
Message-ID: <12158.c169054345@nixpkgs.nixlore.dev>
In-Reply-To: <12158@nixpkgs.nixlore.dev>
References: <12158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12158#issuecomment-169054345
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra yeah, I was on the fence about that. It would also allow me to unquote all the attribute names. I'll do that, thanks.

Speaking of merging values, I should probably also warn/barf if there are multiple values for a given key. That starts looking more like the module system again :smile:
