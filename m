From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Split lego state directories causes account rate limits
Date: Tue, 14 Apr 2020 11:57:03 +0000
Message-ID: <85152.c613399410@nixpkgs.nixlore.dev>
In-Reply-To: <85152@nixpkgs.nixlore.dev>
References: <85152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85152#issuecomment-613399410
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilazy It was reviewed by @flokli and @immae. Catching ratelimits is not something one can easily test or fix. If one has 30 certificates they will run into certificate creation limits, in which only SAN certificates would help. The needed migration code was posted on Discourse and the Github issue for those that run unstable (Lego in ACME was never part of any stable release).
