From: "ArdaXi" <ArdaXi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: security.pam: Rename enableU2F and add opts
Date: Mon, 14 May 2018 05:40:31 +0000
Message-ID: <40455.c388702674@nixpkgs.nixlore.dev>
In-Reply-To: <40455@nixpkgs.nixlore.dev>
References: <40455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40455#issuecomment-388702674
X-GitHub-Login: ArdaXi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Merging is something I'd be reluctant to support because PAM is a rather sensitive part of the system and if you override your own options it's hard to tell what will happen and getting an error seems like a good thing to me. I'm open to feedback on this, of course.

Ideally every PAM module would take a set of options instead, but that would be a pretty significant rework and something I would want to get feedback on first.
