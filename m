From: "mogorman" <mogorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulseaudio-dlna
Date: Wed, 21 Feb 2018 04:17:47 +0000
Message-ID: <35245.c367208614@nixpkgs.nixlore.dev>
In-Reply-To: <35245@nixpkgs.nixlore.dev>
References: <35245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35245#issuecomment-367208614
X-GitHub-Login: mogorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 rolling back the version issue we discussed, as the 0.5.2 version does not correctly connect to the pulseaudio daemon in 17.09 otherwise. I did email the author about possibly cutting a newer release though.
