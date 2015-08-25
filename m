From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC: Harden(ed) NixOS
Date: Tue, 25 Aug 2015 17:03:45 +0000
Message-ID: <7220.c134671683@nixpkgs.nixlore.dev>
In-Reply-To: <7220@nixpkgs.nixlore.dev>
References: <7220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7220#issuecomment-134671683
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has anyone experimented with passing in custom `NIX_CFLAGS_COMPILE` to the existing nixpkgs? I've been overriding the stdenv to pass in `-pie -fPIC` and am running into assorted build issues. Was wondering if there was a known robust way to do that.
