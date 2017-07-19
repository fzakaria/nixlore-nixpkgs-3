From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: make enabling SSL port-specific
Date: Wed, 19 Jul 2017 13:33:36 +0000
Message-ID: <27426.c316388601@nixpkgs.nixlore.dev>
In-Reply-To: <27426@nixpkgs.nixlore.dev>
References: <27426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27426#issuecomment-316388601
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it's possible, but you could just keep enableSSL a hidden setting that you logically OR with forceSSL to decide to force…
