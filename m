From: "snicket2100" <snicket2100@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firejail: local profile handling fixed
Date: Fri, 27 Mar 2020 17:42:31 +0000
Message-ID: <77524.c605148545@nixpkgs.nixlore.dev>
In-Reply-To: <77524@nixpkgs.nixlore.dev>
References: <77524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77524#issuecomment-605148545
X-GitHub-Login: snicket2100
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thatsmydoing I think this should fix your problem https://github.com/NixOS/nixpkgs/pull/83515, I have checked that it still uses local profiles from `/etc/firejail`. Would be great if you could confirm that it fixes the problem for you.
