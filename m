From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Default kernel hard-locks on unstable
Date: Mon, 26 Oct 2015 10:41:27 +0000
Message-ID: <10607.c151096541@nixpkgs.nixlore.dev>
In-Reply-To: <10607@nixpkgs.nixlore.dev>
References: <10607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10607#issuecomment-151096541
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cleverca22 I could not get to a console any of the times this happened, and it was going on every few hours for almost a week before I could work around it.

@domenkozar I think this issue is fixed in 4.1.11; there is a patch backported from 4.2 for a deadlock issue that sounds like this one.
