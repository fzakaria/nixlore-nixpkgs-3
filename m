From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable: postgresql cannot open postgresql.conf permission denied
Date: Sat, 11 Feb 2017 05:06:11 +0000
Message-ID: <8451.c279121948@nixpkgs.nixlore.dev>
In-Reply-To: <8451@nixpkgs.nixlore.dev>
References: <8451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8451#issuecomment-279121948
X-GitHub-Login: spinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With https://github.com/NixOS/nixpkgs/pull/22655 should be easier to test with multiple postgresql versions. If you know how to reproduce this bug, we could add this to the test case.
