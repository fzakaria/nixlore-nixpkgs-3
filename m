From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sublimetext3 fails to run
Date: Sat, 04 May 2019 13:34:17 +0000
Message-ID: <60807.c489327589@nixpkgs.nixlore.dev>
In-Reply-To: <60807@nixpkgs.nixlore.dev>
References: <60807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60807#issuecomment-489327589
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Until https://github.com/NixOS/nixpkgs/pull/60909 is build by hydra, here is a small localized patch you can cherry-pick to your nixpkgs to avoid rebuild of everything:

https://github.com/NixOS/nixpkgs/commit/63a32e4828e5aef57661520932c2cd624a3174a0
