From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brotli: ensure CMAKE_SYSTEM_NAME=Windows on mingw cross builds
Date: Sun, 23 Sep 2018 08:25:21 +0000
Message-ID: <46773.c423800229@nixpkgs.nixlore.dev>
In-Reply-To: <46773@nixpkgs.nixlore.dev>
References: <46773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46773#issuecomment-423800229
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's possible to create the setup hook once, based on the platform, but I don't see a simple nice way immediately.
