From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Default integer size in Fortran
Date: Tue, 09 Jun 2020 17:40:29 +0000
Message-ID: <35208.c641468908@nixpkgs.nixlore.dev>
In-Reply-To: <35208@nixpkgs.nixlore.dev>
References: <35208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35208#issuecomment-641468908
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That actually seems to solve the problem on `master`, not that I exactly understand how. I suppose the "fix" that may be in order here is to make `opencv` use `openblasCompat` on the stable branches.
