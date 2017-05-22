From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnat compiler results in error when run
Date: Mon, 22 May 2017 10:08:36 +0000
Message-ID: <25986.c303057654@nixpkgs.nixlore.dev>
In-Reply-To: <25986@nixpkgs.nixlore.dev>
References: <25986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25986#issuecomment-303057654
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, this can be worked around by an environment variable, e.g. `hardeningDisable=all`.

More background: https://github.com/NixOS/nixpkgs/issues/18995
