From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lp_solve: mark as broken
Date: Sat, 19 Mar 2016 19:09:00 +0000
Message-ID: <14037.c198769998@nixpkgs.nixlore.dev>
In-Reply-To: <14037@nixpkgs.nixlore.dev>
References: <14037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14037#issuecomment-198769998
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this was triggered by glibc-2.23 update and tried to fix this when the update was new, but I didn't get to understand this whole `FALSE` business and the package didn't seem important enough (to me) to invest more time.
