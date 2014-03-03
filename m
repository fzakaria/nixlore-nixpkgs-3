From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] zfs: Misc fixes
Date: Mon, 03 Mar 2014 22:46:01 +0000
Message-ID: <1537.c36570542@nixpkgs.nixlore.dev>
In-Reply-To: <1537@nixpkgs.nixlore.dev>
References: <1537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1537#issuecomment-36570542
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have added a fix for compiling the SPL on kernels 3.12 and later.

Does anyone have any objections in me pushing these changes? They fix real bugs that have been detected since the latest stable releases (including one that causes metadata corruption) and I have tested that they really fix the problems.
