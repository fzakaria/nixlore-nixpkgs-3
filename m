From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sw-raid: make mdmon start from initrd
Date: Sun, 28 Feb 2016 09:19:39 +0000
Message-ID: <13447.c189830835@nixpkgs.nixlore.dev>
In-Reply-To: <13447@nixpkgs.nixlore.dev>
References: <13447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13447#issuecomment-189830835
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we can merge this -- problem with a leftover `mdmon` is not serious because it kills itself after some time anyway (see above). Otherwise this looks good and safe -- just needs commit squashing, maybe.
