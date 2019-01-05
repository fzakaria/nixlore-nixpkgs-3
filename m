From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bitwig-studio2: 2.3.5 -> 2.4.3
Date: Sat, 05 Jan 2019 16:16:13 +0000
Message-ID: <53451.c451668212@nixpkgs.nixlore.dev>
In-Reply-To: <53451@nixpkgs.nixlore.dev>
References: <53451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53451#issuecomment-451668212
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recommend using `(auto)patchelf` instead of using `LD_LIBRARY_PATH`. Note that studio1 does both.
