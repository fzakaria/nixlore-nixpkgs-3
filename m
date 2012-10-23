From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mostly blank screen after x-updates merge.
Date: Tue, 23 Oct 2012 19:05:24 +0000
Message-ID: <163.c9713973@nixpkgs.nixlore.dev>
In-Reply-To: <163@nixpkgs.nixlore.dev>
References: <163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163#issuecomment-9713973
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just noticed and merged https://github.com/NixOS/nixpkgs/pull/140
That should make the proprietary drivers work. Edit: hydra at least succeeds to build them now (only caught for some kernels at this moment).

Or maybe the referenced NixOS pull request is also needed, but I really don't feel competent to merge that one.
