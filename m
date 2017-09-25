From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcj: use from gcc6
Date: Mon, 25 Sep 2017 18:27:01 +0000
Message-ID: <29758.c331970492@nixpkgs.nixlore.dev>
In-Reply-To: <29758@nixpkgs.nixlore.dev>
References: <29758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29758#issuecomment-331970492
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most of the Java-based stuff uses OpenJDK, that's for sure — pdftk is just a rare case that was GCJ-only all its life, with no support for any kind of usual JDK.
