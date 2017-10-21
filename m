From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig: init at 0.1.1
Date: Sat, 21 Oct 2017 16:46:38 +0000
Message-ID: <30598.c338415858@nixpkgs.nixlore.dev>
In-Reply-To: <30598@nixpkgs.nixlore.dev>
References: <30598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30598#issuecomment-338415858
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm I changed it to `stdenv.cc.libc_dev`. It evaluates to the same expression on NixOS.
