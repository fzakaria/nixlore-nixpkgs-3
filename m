From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoneminder: Fix installation location for cgi-bin
Date: Fri, 03 Jan 2020 02:43:00 +0000
Message-ID: <76855.c570440943@nixpkgs.nixlore.dev>
In-Reply-To: <76855@nixpkgs.nixlore.dev>
References: <76855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76855#issuecomment-570440943
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should report this upstream, they could switch from CMAKE_INSTALL_ to CMAKE_INSTALL_FULL_ as described in https://cmake.org/cmake/help/v3.16/module/GNUInstallDirs.html .
