From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustCrate: Add "-r" to cp to make it work under Mac OS
Date: Fri, 27 Mar 2020 12:32:29 +0000
Message-ID: <83488.c604974428@nixpkgs.nixlore.dev>
In-Reply-To: <83488@nixpkgs.nixlore.dev>
References: <83488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83488#issuecomment-604974428
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure this is right. This might fix the issue but it looks like it adds "trash" to `$out/bin`?

We clearly do not want to have files (or directories) named `'target/bin/hello_world_bin.dSYM'` in $out/bin? Am I missing something.
