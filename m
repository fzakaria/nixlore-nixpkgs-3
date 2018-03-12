From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wxhexeditor: 0.22 -> 0.24
Date: Mon, 12 Mar 2018 20:12:44 +0000
Message-ID: <36832.c372446936@nixpkgs.nixlore.dev>
In-Reply-To: <36832@nixpkgs.nixlore.dev>
References: <36832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36832#issuecomment-372446936
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no aarch64 box, but I found this thread in wxHexEditor issue tracker:
https://github.com/EUA/wxHexEditor/issues/90 and the associated patch.
This is exactly the error in the build log, so I have just pushed a commit with the patch, and I would like ofborg to try again building with this patch. I hope this does not count as abusing ofborg :°
If this does not work, I will stop the experiment, remove the commit and restrict platforms to x86 as you suggested.
