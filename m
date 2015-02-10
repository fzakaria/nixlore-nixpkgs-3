From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Fully declarative modules
Date: Tue, 10 Feb 2015 15:12:31 +0000
Message-ID: <2563.c73715181@nixpkgs.nixlore.dev>
In-Reply-To: <2563@nixpkgs.nixlore.dev>
References: <2563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2563#issuecomment-73715181
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does more than just override `lib` for module evaluation, but that specific change was added so that we could specify a particular nixpkgs revision in the deployment expressions and still use nixops regardless of what nixpkgs was in NIX_PATH (as long as it was new enough to have these changes of course)
