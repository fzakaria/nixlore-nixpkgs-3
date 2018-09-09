From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musl: 1.1.19 -> 1.1.20
Date: Sun, 09 Sep 2018 22:26:24 +0000
Message-ID: <46064.c419749538@nixpkgs.nixlore.dev>
In-Reply-To: <46064@nixpkgs.nixlore.dev>
References: <46064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46064#issuecomment-419749538
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have fixes/cleanup for packages impacted by this when building musl-native, but even so they're minor (and often are the things we'll be doing for glibc 2.28 re:memfd_create, I believe) and been using this in my own work and LGTM.
