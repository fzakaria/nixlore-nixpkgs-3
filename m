From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mynewt-newt: 1.3.0 -> 1.7.0, use buildGoModule
Date: Sat, 11 Jan 2020 15:58:06 +0000
Message-ID: <77516.c573328956@nixpkgs.nixlore.dev>
In-Reply-To: <77516@nixpkgs.nixlore.dev>
References: <77516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77516#issuecomment-573328956
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like 1.7.0 has a bug which prevents `newt upgrade` working with mcuboot (Unreleased workaround/fix is here https://github.com/apache/mynewt-newt/commit/7d4ef3fe65a9a83cc58e7bd973654ad235cc68bc). Not sure if we should patch it or just wait for a release...
