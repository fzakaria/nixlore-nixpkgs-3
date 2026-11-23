From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wireguard module issue / upgrade 18.09 -> 19.03
Date: Mon, 23 Nov 2026 21:15:32 +0000
Message-ID: <56040.c7114218250@nixpkgs.nixlore.dev>
In-Reply-To: <56040@nixpkgs.nixlore.dev>
References: <56040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56040#issuecomment-7114218250
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we can close this one. AFAICT, there was a distro version upgrade without a reboot, that caused Wireguard to not work. Or perhaps it didn't work because it was disabled? Anyway, it's over 7 years ago and Wireguard definitely works in NixOS (I've been using it for years).
