From: "adevress" <adevress@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc: include libnss_sss.so
Date: Tue, 23 Jun 2015 11:45:14 +0000
Message-ID: <1868.c114462790@nixpkgs.nixlore.dev>
In-Reply-To: <1868@nixpkgs.nixlore.dev>
References: <1868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1868#issuecomment-114462790
X-GitHub-Login: adevress
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you see any way to do it without modifying stdenv and trigger the recompilation of half of the world ? 
It is necessary that libnsss_sss is visible inside any build using fetchgit
