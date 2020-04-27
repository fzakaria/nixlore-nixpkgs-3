From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: wrapper: add libva to libs
Date: Mon, 27 Apr 2020 12:05:38 +0000
Message-ID: <81917.c619941855@nixpkgs.nixlore.dev>
In-Reply-To: <81917@nixpkgs.nixlore.dev>
References: <81917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81917#issuecomment-619941855
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This time I'm sure I'm testing firefox-nightly with the wrapper from this branch:
```fish
export MOZ_LOG="PlatformDecoderModule:5"; \
 set f (~/code/nixcfg/nixbuild.sh -A latest.firefox-nightly-bin); \
$f/bin/firefox --no-remote -P vaapi &> /tmp/firefox
```

similar logs as I posted ~1 hr ago, with two commits now, pushing now.
