From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] update most packages I maintain
Date: Sat, 12 Jan 2019 08:11:14 +0000
Message-ID: <53818.c453729052@nixpkgs.nixlore.dev>
In-Reply-To: <53818@nixpkgs.nixlore.dev>
References: <53818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53818#issuecomment-453729052
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gnidorah we don't build static libraries usually like most linux distributions, but they should work. There is a static overlay called pkgsStatic that enables static linking by default in some packages.
