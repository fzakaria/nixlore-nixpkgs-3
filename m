From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unity3d permission error
Date: Mon, 02 Jan 2017 13:55:00 +0000
Message-ID: <21579.c269975415@nixpkgs.nixlore.dev>
In-Reply-To: <21579@nixpkgs.nixlore.dev>
References: <21579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21579#issuecomment-269975415
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Thanks, that works! Is this documented somewhere?

Nikolay Amiantov <notifications@github.com> writes:

> You need to install Chromium SUID binary (`security.chromiumSuidSandbox.enable = true;`).
>
> --
> You are receiving this because you authored the thread.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/issues/21579#issuecomment-269967595

--
