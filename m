From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stage-1: fix predictable interface names in initrd
Date: Sat, 08 Feb 2020 14:10:39 +0000
Message-ID: <79532.c583739918@nixpkgs.nixlore.dev>
In-Reply-To: <79532@nixpkgs.nixlore.dev>
References: <79532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79532#issuecomment-583739918
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm referring to @ju1m's module here, not @arianvp's PR, which IIRC didn't quite work for me.

Just for clarification: This PR should also (at least semantically) include the same changes as @ju1m's module does. Taking the rules from udev itself is better IMHO. Thanks!
