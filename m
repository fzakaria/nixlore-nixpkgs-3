From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] findutils: plug memory hole in find
Date: Thu, 16 Feb 2017 18:25:38 +0000
Message-ID: <22857.c280415322@nixpkgs.nixlore.dev>
In-Reply-To: <22857@nixpkgs.nixlore.dev>
References: <22857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22857#issuecomment-280415322
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream now pushed a different but functionally equivalent fix, so I took that "wording" instead.  Thanks for getting this moving!

valgrind still shows some leaks for me, but they seem small now (hopefully constant amount), and no bad `free`s were detected.
