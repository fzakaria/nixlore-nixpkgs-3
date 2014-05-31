From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Adding SweetHome3D, TexturesLibraryEditor, FurnitureLibraryEditor
Date: Sat, 31 May 2014 20:15:18 +0000
Message-ID: <2278.c44758577@nixpkgs.nixlore.dev>
In-Reply-To: <2278@nixpkgs.nixlore.dev>
References: <2278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2278#issuecomment-44758577
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat interestingly enough your JVM seems to be running in 32bit mode.. Can you please retry with the expressions that I just pushed? I cannot reproduce the bug using your expressions. If this doesn't work then the heap space problems are likely due to graphics. Thank you for the log, by the way.
