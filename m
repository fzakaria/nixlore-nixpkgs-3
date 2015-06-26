From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: Emacs now can access all NixOS info files
Date: Fri, 26 Jun 2015 13:59:34 +0000
Message-ID: <8519.c115699070@nixpkgs.nixlore.dev>
In-Reply-To: <8519@nixpkgs.nixlore.dev>
References: <8519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8519#issuecomment-115699070
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti If you are talking about the OS `info` binary file, then yes, nothing will change. If you are talking about the Emacs `info` command, then, this is exactly what this patch is about :-). With this patch, the `info` Emacs command will display a list of all info files registered in NixOS.
