From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tinc module fails if private key missing
Date: Fri, 06 Feb 2015 07:04:37 +0000
Message-ID: <6195.c73192427@nixpkgs.nixlore.dev>
In-Reply-To: <6195@nixpkgs.nixlore.dev>
References: <6195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6195#issuecomment-73192427
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In any case, it's probably better to give an absolute path, so we can take advantage of nix's purity and avoid bugs like this :-)
