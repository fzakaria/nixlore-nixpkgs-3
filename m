From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgitPrivate: put our custom ssh on PATH
Date: Tue, 07 Nov 2017 13:40:13 +0000
Message-ID: <31356.c342484993@nixpkgs.nixlore.dev>
In-Reply-To: <31356@nixpkgs.nixlore.dev>
References: <31356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31356#issuecomment-342484993
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that I haven't been able to use `fetchgitPrivate` without sandbox. I thought that on NixOS we don't use restricted eval and that therefore it should be able to reach a ssh config at say `/etc/nixos/ssh/config`.
