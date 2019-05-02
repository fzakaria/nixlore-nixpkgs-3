From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: UIDs are not assigned for all service module users
Date: Thu, 02 May 2019 16:06:30 +0000
Message-ID: <60732.c488733015@nixpkgs.nixlore.dev>
In-Reply-To: <60732@nixpkgs.nixlore.dev>
References: <60732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60732#issuecomment-488733015
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The long-term fix is to determine which modules have users without UID assignments and either remove their need for a user, or assign the user a uid.

Well, then those two packages are currently not compliant.

> An alternative solution could be to augment the automatic uid assignment system to not reuse IDs.

Would that include a solution for this problem? https://github.com/NixOS/nixpkgs/issues/60732#issuecomment-488606670
