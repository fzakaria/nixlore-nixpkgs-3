From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin-stdenv: remove python dependencies
Date: Fri, 02 Jun 2017 07:11:09 +0000
Message-ID: <26310.c305708340@nixpkgs.nixlore.dev>
In-Reply-To: <26310@nixpkgs.nixlore.dev>
References: <26310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26310#issuecomment-305708340
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 would it be possible to save the build directory to an output and then build the docs from that? That way, you could have the docs without a full rebuild and without making it a requirement of the stdenv.
