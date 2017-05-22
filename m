From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grib-api: Provide python bindings
Date: Mon, 22 May 2017 14:42:16 +0000
Message-ID: <25990.c303120510@nixpkgs.nixlore.dev>
In-Reply-To: <25990@nixpkgs.nixlore.dev>
References: <25990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25990#issuecomment-303120510
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, by default we would build with bindings, however, the main output would not contain them. Instead, they're in the package.py derivation/output.
