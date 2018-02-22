From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awsebcli: 3.12.2 -> 3.12.3
Date: Thu, 22 Feb 2018 07:45:29 +0000
Message-ID: <35315.r98470266@nixpkgs.nixlore.dev>
In-Reply-To: <35315@nixpkgs.nixlore.dev>
References: <35315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35315#pullrequestreview-98470266
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Two things that were not perfect even before this change:
- You could use `oldAttrs.src.override`.
- The description shouldn't contain a period

Reviewed-by: dotlambda <dotlambda@users.noreply.github.com>
