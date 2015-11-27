From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: 1.12.7 -> 2.0.0
Date: Fri, 27 Nov 2015 04:10:41 +0000
Message-ID: <11292.c160037360@nixpkgs.nixlore.dev>
In-Reply-To: <11292@nixpkgs.nixlore.dev>
References: <11292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11292#issuecomment-160037360
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you must use the version under all-versions, or the build will break when wireshark does the next update

the full path is currently https://www.wireshark.org/download/src/all-versions/wireshark-2.0.0.tar.bz2
