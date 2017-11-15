From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-surfboard-exporter: init at 2.0.0
Date: Wed, 15 Nov 2017 04:37:12 +0000
Message-ID: <31645.c344483583@nixpkgs.nixlore.dev>
In-Reply-To: <31645@nixpkgs.nixlore.dev>
References: <31645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31645#issuecomment-344483583
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the code, doesn't look like it writes any files. Everything is stdout or the http socket opened. I've removed the work dir and private tmp attributes. I also fixed the commit message on service commit to prefix with nixos/
