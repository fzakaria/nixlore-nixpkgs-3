From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rubyPackages: remove global v8 pinning
Date: Fri, 01 Nov 2019 13:18:50 +0000
Message-ID: <72419.c548784693@nixpkgs.nixlore.dev>
In-Reply-To: <72419@nixpkgs.nixlore.dev>
References: <72419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72419#issuecomment-548784693
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli I agree. At least for 3.14 it seems to much of a hassle to get it to build on aarch64 and we can now even remove 3.16.14, because no other package references it after the removal of `therubyracer` (which I didn't notice before).
