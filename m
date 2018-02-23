From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cocoa problems when trying to build gst-plugins-bad-1.12.3 on macOS / Darwin
Date: Fri, 23 Feb 2018 15:34:32 +0000
Message-ID: <35322.c368042655@nixpkgs.nixlore.dev>
In-Reply-To: <35322@nixpkgs.nixlore.dev>
References: <35322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35322#issuecomment-368042655
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What is the difference that makes this a problem with Nix and not when building manually with XCode provided toolchain?

We still use headers from MacOS 10.9 SDK and I'm not sure if ARC was even available then.
