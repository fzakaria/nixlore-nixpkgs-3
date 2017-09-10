From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacity: 2.1.2 -> 2.1.3
Date: Sun, 10 Sep 2017 10:18:49 +0000
Message-ID: <29179.c328333218@nixpkgs.nixlore.dev>
In-Reply-To: <29179@nixpkgs.nixlore.dev>
References: <29179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29179#issuecomment-328333218
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `autoreconf -vi` thing seems to work here, I get a `2.1.3` audacity (from this branch) which is linked against the system's `ffmpeg` libs (among others).
