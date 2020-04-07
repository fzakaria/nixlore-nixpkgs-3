From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luminance-hdr: use Qt5's mkDerivation
Date: Tue, 07 Apr 2020 22:35:25 +0000
Message-ID: <84361.r389537512@nixpkgs.nixlore.dev>
In-Reply-To: <84361@nixpkgs.nixlore.dev>
References: <84361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84361#pullrequestreview-389537512
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

With these changes the program no longer crashes on startup.

Cosmetic: maybe put the `mkDerivation` at the beginning of the argument list?

Reviewed-by: mmilata <mmilata@users.noreply.github.com>
