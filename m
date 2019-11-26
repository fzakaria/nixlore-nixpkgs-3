From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: pass jdk11_headless to --server_javabase
Date: Tue, 26 Nov 2019 23:40:18 +0000
Message-ID: <74279.c558863835@nixpkgs.nixlore.dev>
In-Reply-To: <74279@nixpkgs.nixlore.dev>
References: <74279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74279#issuecomment-558863835
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's because `jdk11_headless` is the same as `jdk11` on darwin: https://github.com/NixOS/nixpkgs/blob/f73e006509c81b0f0bf9d208fc9f6517e6615ca0/pkgs/top-level/all-packages.nix#L8127-L8131
