From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: 1.30.2 -> 1.31.0
Date: Wed, 06 Feb 2019 22:57:07 +0000
Message-ID: <55362.c461221682@nixpkgs.nixlore.dev>
In-Reply-To: <55362@nixpkgs.nixlore.dev>
References: <55362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55362#issuecomment-461221682
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just reverted #52419 on my local nixpkgs so can someone verify whether or not the native modules have their dependencies? Such as for `ldd result/lib/vscode/resources/app/node_modules.asar.unpacked/node-pty/build/Release/pty.node`, since I'm getting `libstdc++.so.6 => not found`. 

Actually seems to work without it so let's leave it like this.
