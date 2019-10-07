From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mumble,murmur: 1.2.19 -> 1.3.0
Date: Mon, 07 Oct 2019 22:23:42 +0000
Message-ID: <68800.c539229596@nixpkgs.nixlore.dev>
In-Reply-To: <68800@nixpkgs.nixlore.dev>
References: <68800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68800#issuecomment-539229596
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This (seems to) break(s) mumble.override. As in, building `mumble.override { pulseSupport = true; }` doesn't work anymore.
