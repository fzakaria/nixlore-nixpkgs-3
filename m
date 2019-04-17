From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sndio init and add support
Date: Wed, 17 Apr 2019 21:57:30 +0000
Message-ID: <59652.c484276660@nixpkgs.nixlore.dev>
In-Reply-To: <59652@nixpkgs.nixlore.dev>
References: <59652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59652#issuecomment-484276660
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I split it into "bin" and "dev" and assigned libsndio = sndio.dev, does that work for you?
