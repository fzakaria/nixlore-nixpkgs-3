From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] systemd: patch to build on musl
Date: Mon, 04 May 2020 13:44:46 +0000
Message-ID: <37715.c623472918@nixpkgs.nixlore.dev>
In-Reply-To: <37715@nixpkgs.nixlore.dev>
References: <37715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37715#issuecomment-623472918
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92  both `libudev` and `libsystemd` can be built statically I recently discovered.  So they'll probably (hopefully) also be more friendly to build with musl?
