From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Wrapped ${mailbox.name} in "s to allow for space in mailbox names.
Date: Tue, 06 Feb 2018 16:09:06 +0000
Message-ID: <34629.c363472048@nixpkgs.nixlore.dev>
In-Reply-To: <34629@nixpkgs.nixlore.dev>
References: <34629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34629#issuecomment-363472048
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about asserting `mailbox.name` doesn't contain `"`?
