From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] notmuch-bower: init at 2017-09-27
Date: Sun, 01 Oct 2017 23:07:09 +0000
Message-ID: <29856.c333413533@nixpkgs.nixlore.dev>
In-Reply-To: <29856@nixpkgs.nixlore.dev>
References: <29856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29856#issuecomment-333413533
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've improved your package in https://github.com/NixOS/nixpkgs/pull/29856/commits/61bb2d44ef7c0bad1dc039fad7fced516128f7bc

I have one reservation: it seems that adding this under the name of `bower` will confuse a lot of people who will want to install JS bower. May we rename it to `bower-mail` or `notmuch-bower`?
