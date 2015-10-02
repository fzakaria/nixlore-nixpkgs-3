From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fully support large file on x86-32
Date: Fri, 02 Oct 2015 13:59:44 +0000
Message-ID: <10181.c145029529@nixpkgs.nixlore.dev>
In-Reply-To: <10181@nixpkgs.nixlore.dev>
References: <10181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10181#issuecomment-145029529
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I read now, that define magically changes sizes of some fields, which may cause problem if the particular package isn't ready for it. I think it needs to be fixed per-package &ndash; it might often be called "large file support" (the problem shouldn't happen on x86_64).
