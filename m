From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add port type
Date: Sun, 28 Oct 2018 16:50:44 +0000
Message-ID: <48687.c433721909@nixpkgs.nixlore.dev>
In-Reply-To: <48687@nixpkgs.nixlore.dev>
References: <48687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48687#issuecomment-433721909
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:+1:

Have come across services that incorrectly set their port type to `int`. Using this type for all services will be harder to merge. I'd rather have this merged and have a separate PR (or PRs) to fix the types in the different services.
