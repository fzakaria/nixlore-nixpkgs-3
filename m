From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libressl: 2.2.4 -> 2.3.1
Date: Sun, 22 Nov 2015 17:26:20 +0000
Message-ID: <11196.c158779746@nixpkgs.nixlore.dev>
In-Reply-To: <11196@nixpkgs.nixlore.dev>
References: <11196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11196#issuecomment-158779746
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:+1:

Please note that libressl dropped some more functionality in the 2.3 series that will cause build failures with some older code that relies on the full openssl API.
