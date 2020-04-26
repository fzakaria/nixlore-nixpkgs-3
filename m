From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] binutils: 2.31.1 -> 2.34
Date: Sun, 26 Apr 2020 20:49:22 +0000
Message-ID: <85951.c619622797@nixpkgs.nixlore.dev>
In-Reply-To: <85951@nixpkgs.nixlore.dev>
References: <85951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85951#issuecomment-619622797
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbogdan you did it! That was the issue! me and @flokli just verified that setting `ac_cv_func_lchmod=no` fixes the issues we had seen.
