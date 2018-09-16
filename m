From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can we get rid of qt4?
Date: Sun, 16 Sep 2018 02:35:26 +0000
Message-ID: <46719.c421676062@nixpkgs.nixlore.dev>
In-Reply-To: <46719@nixpkgs.nixlore.dev>
References: <46719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46719#issuecomment-421676062
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jcumming you could also do something like `(import (builtins.fetchurl { url = "https://github.com/nixos/nixpkgs/archive/abcdef123456.tar.gz"; sha256 = "blahblah"; }) {}).qt4` in your expressions
