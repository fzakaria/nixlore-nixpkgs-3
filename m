From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Radeon issue with latest kernel?
Date: Wed, 11 Oct 2017 18:38:49 +0000
Message-ID: <30188.c335907231@nixpkgs.nixlore.dev>
In-Reply-To: <30188@nixpkgs.nixlore.dev>
References: <30188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30188#issuecomment-335907231
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me, the first bad commit is actually 332dc7c719f805812eb5f33ab3e4670bb5b10d69, so the bug must have been introduced in `mesa-17.1.10`.
