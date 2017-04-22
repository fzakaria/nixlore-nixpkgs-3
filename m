From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustc: 1.15.1 -> 1.16.0, cargo: 1.16.0 -> 1.17.0, bootstrap: 1.14.0 -> 1.15.1
Date: Sat, 22 Apr 2017 15:31:24 +0000
Message-ID: <24141.c296381000@nixpkgs.nixlore.dev>
In-Reply-To: <24141@nixpkgs.nixlore.dev>
References: <24141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24141#issuecomment-296381000
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm against adding this as `rustc_1_16_0` - this will hide the upgrade from everyone. Instead, we could rename our current `rust` to `rustDarwin` and merge this. This plus `rust = rustDarwin` on `darwin` won't break  anything.
