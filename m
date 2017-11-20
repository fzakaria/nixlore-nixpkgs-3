From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dns-root-data: 2017-08-29 -> 2017-10-24
Date: Mon, 20 Nov 2017 09:53:42 +0000
Message-ID: <31331.c345645305@nixpkgs.nixlore.dev>
In-Reply-To: <31331@nixpkgs.nixlore.dev>
References: <31331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31331#issuecomment-345645305
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I understand that the scheme makes sense for binaries, I think for fixed-output derivations it is actually rather odd and prevents reuse of the binary cache.
