From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openshot-qt: 2.2.0 -> 2.3.1
Date: Thu, 13 Apr 2017 13:12:47 +0000
Message-ID: <24868.c293891316@nixpkgs.nixlore.dev>
In-Reply-To: <24868@nixpkgs.nixlore.dev>
References: <24868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24868#issuecomment-293891316
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> looks like version mismatch, but i cannot tell why.

It looks to me like a linker error rather than a version mismatch. (Version mismatches always result in a segmentation fault.) It may be related to the issues I commented on.
