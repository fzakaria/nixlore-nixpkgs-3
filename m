From: "nxg" <nxg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chicken scheme doesn't work out of the box
Date: Wed, 04 Aug 2021 19:56:58 +0000
Message-ID: <65270.c892932819@nixpkgs.nixlore.dev>
In-Reply-To: <65270@nixpkgs.nixlore.dev>
References: <65270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65270#issuecomment-892932819
X-GitHub-Login: nxg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current `chicken` package installs v5.2.0.  The problem described here doesn't seem to occur in this version: compiling the `hello.scm` produces a working executable.  So it looks like it can be closed.
