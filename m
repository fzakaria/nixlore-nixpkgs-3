From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slic3r-prusa3d: 1.40.1 -> 1.41.0
Date: Wed, 03 Oct 2018 17:56:20 +0000
Message-ID: <44077.c426734616@nixpkgs.nixlore.dev>
In-Reply-To: <44077@nixpkgs.nixlore.dev>
References: <44077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44077#issuecomment-426734616
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@timokau Sadly no, but it seems to happen during linking of libslic3r.a

Likely the problem has been happening in earlier versions though. https://github.com/NixOS/nixpkgs/pull/43102 also failed.

I've marked aarch64-linux as unsupported for now.
