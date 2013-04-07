From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv-updates: perl test fails
Date: Sun, 07 Apr 2013 10:28:50 +0000
Message-ID: <454.c16012759@nixpkgs.nixlore.dev>
In-Reply-To: <454@nixpkgs.nixlore.dev>
References: <454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454#issuecomment-16012759
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose you're using the current stdenv-updates with updated perl (5.16.3).

No problem to disable this test as well. On hydra and my machine this test succeeds. Is there something special about your configuration?
