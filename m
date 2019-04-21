From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openblas: trouble with DYANAMIC_ARCH feature and bug in AVX512 code
Date: Sun, 21 Apr 2019 19:41:44 +0000
Message-ID: <59708.c485277304@nixpkgs.nixlore.dev>
In-Reply-To: <59708@nixpkgs.nixlore.dev>
References: <59708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59708#issuecomment-485277304
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure if Nehalem and Haswell would still work on all AMD systems. A choice of a fixed target would require a careful investigation, which CPUs are compatible. It is unfortunate that the Athlon target does not to work anymore (that was a conservative but safe choice).
