From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: use relative cmake LIBDIR
Date: Sun, 15 Mar 2020 14:29:45 +0000
Message-ID: <82654.c599217569@nixpkgs.nixlore.dev>
In-Reply-To: <82654@nixpkgs.nixlore.dev>
References: <82654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82654#issuecomment-599217569
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I couldn't find any upstream issue about this, but changes that involve `CMAKE_INSTALL_LIBDIR` tend to favor relative paths: [34574](https://code.wireshark.org/review/#/c/34574/) [23043](https://code.wireshark.org/review/#/c/23043/)
