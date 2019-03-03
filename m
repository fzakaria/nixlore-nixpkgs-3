From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dlib: improve AVX configuration
Date: Sun, 03 Mar 2019 14:16:01 +0000
Message-ID: <56786.c469027171@nixpkgs.nixlore.dev>
In-Reply-To: <56786@nixpkgs.nixlore.dev>
References: <56786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56786#issuecomment-469027171
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it's worth bothering with a having an option, since one can use `overrideAttrs` to modify `configureFlags`.
