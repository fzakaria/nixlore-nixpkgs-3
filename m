From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtkd: dontStrip as a workaround for binutils strip problem
Date: Tue, 29 May 2018 22:45:37 +0000
Message-ID: <41226.c392971888@nixpkgs.nixlore.dev>
In-Reply-To: <41226@nixpkgs.nixlore.dev>
References: <41226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41226#issuecomment-392971888
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 `gtkd`'s `meta.platforms` includes darwin but its dependency `libgda` is unsupported.
