From: "hamishmack" <hamishmack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-fonts: fix on macOS
Date: Mon, 29 Oct 2018 00:34:58 +0000
Message-ID: <49085.c433757456@nixpkgs.nixlore.dev>
In-Reply-To: <49085@nixpkgs.nixlore.dev>
References: <49085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49085#issuecomment-433757456
X-GitHub-Login: hamishmack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to use @joachifm's suggestion.  I had to pass `-m 444` to `install` to remove executable bit from the files.
