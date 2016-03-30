From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mfi: init at 2.1.11
Date: Wed, 30 Mar 2016 21:27:40 +0000
Message-ID: <14297.c203642188@nixpkgs.nixlore.dev>
In-Reply-To: <14297@nixpkgs.nixlore.dev>
References: <14297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14297#issuecomment-203642188
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Breaking this into several commits would have made it easier to review.

Apart from a couple of minor stylistic points, this looks superficially okay on first pass, though it is somewhat unfortunate that it is necessary to re-introduce old versions of v8 and mongodb.

Re: sharing uid with unifi, that makes sense if they are supposed to share data or it is otherwise required for normal operation, but this is really something you as a consumer of the service will know best.
