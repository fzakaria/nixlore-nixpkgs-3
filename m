From: "vrthra" <vrthra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlterm: Disable darwin compilaton
Date: Mon, 13 Jun 2016 23:43:57 +0000
Message-ID: <16204.c225740730@nixpkgs.nixlore.dev>
In-Reply-To: <16204@nixpkgs.nixlore.dev>
References: <16204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16204#issuecomment-225740730
X-GitHub-Login: vrthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is the right way to specify the platforms? I have access only to a `x86_64` box, and have no way of testing if my submissions work in `darwin` or `i686`. Should I specify the platforms to be just `x86_64` or take a chance, and specify either as `linux` or `unix`, and wait for compilation to fail in hydra?
