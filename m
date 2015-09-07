From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] environment.pathsToLink = [ "/share" ];
Date: Mon, 07 Sep 2015 14:44:37 +0000
Message-ID: <9622.c138316437@nixpkgs.nixlore.dev>
In-Reply-To: <9622@nixpkgs.nixlore.dev>
References: <9622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9622#issuecomment-138316437
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It isn't just locale. Most of data belongs into "/share" and there's no need to symlink it. I'll push the list above by hand soon to both master and 15.09 (unless someone does it first).
