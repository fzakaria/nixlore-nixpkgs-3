From: "HappyEnt" <HappyEnt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] googleearth: 6.0.3.2197 -> 7.1.4.1529
Date: Thu, 02 Feb 2017 20:51:55 +0000
Message-ID: <22377.c277079702@nixpkgs.nixlore.dev>
In-Reply-To: <22377@nixpkgs.nixlore.dev>
References: <22377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22377#issuecomment-277079702
X-GitHub-Login: HappyEnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a function for checking the system architecture already included in stdenv.
`stdenv.isx86_64` and `stdenv.isi686` or maybe even `stdenv.is64bit`.
