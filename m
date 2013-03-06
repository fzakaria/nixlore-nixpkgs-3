From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] recode-3.7-git
Date: Wed, 06 Mar 2013 09:02:21 +0000
Message-ID: <354.c14488973@nixpkgs.nixlore.dev>
In-Reply-To: <354@nixpkgs.nixlore.dev>
References: <354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354#issuecomment-14488973
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. You may try `NIX_CFLAGS_LINK` instead. It has helped me at least in the case of ufoai (I don't know the difference between these two). Relative paths may be tricky in this case as it's not always clear what is the current directory.
