From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ocaml4.06.1-re2-0.11.0 installation fails on macOS
Date: Thu, 28 Mar 2019 07:55:08 +0000
Message-ID: <58178.c477487676@nixpkgs.nixlore.dev>
In-Reply-To: <58178@nixpkgs.nixlore.dev>
References: <58178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58178#issuecomment-477487676
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You don’t have to add GCC to the build inputs. It’s an upstream bug in their build system.

There is a working fix in the PR I’ve linked above.
