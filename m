From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pytest doesn't find xdist
Date: Thu, 27 Dec 2018 14:26:47 +0000
Message-ID: <45060.c450160035@nixpkgs.nixlore.dev>
In-Reply-To: <45060@nixpkgs.nixlore.dev>
References: <45060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45060#issuecomment-450160035
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed with https://github.com/NixOS/nixpkgs/commit/364c59dd9435ab9aedb79282568b0eeb5b0cbcc0. It silently failed because of a missing dependency.
