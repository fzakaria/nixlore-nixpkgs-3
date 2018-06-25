From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] 1password: check binary code signature during build
Date: Mon, 25 Jun 2018 19:48:01 +0000
Message-ID: <42580.c400072961@nixpkgs.nixlore.dev>
In-Reply-To: <42580@nixpkgs.nixlore.dev>
References: <42580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42580#issuecomment-400072961
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A setup hook might be a good idea for signed tarballs. In this case, the tarball itself isn't signed but contains a binary and a signature file. I don't see a good generic solution for this.
