From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cura: 4.4.0 -> 4.5.0
Date: Tue, 10 Mar 2020 10:28:43 +0000
Message-ID: <82196.c597013197@nixpkgs.nixlore.dev>
In-Reply-To: <82196@nixpkgs.nixlore.dev>
References: <82196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82196#issuecomment-597013197
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> not part of your PR, but cura isn't properly wrapped, it's picking up other python packages:
> ...

Did this also occur with 4.4.0?

I might have missed `libsavitar` dependency which is updated in PR #75130 in lockstep.
I will update this PR later on.
