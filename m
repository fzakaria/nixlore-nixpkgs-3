From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE5 starting slow on unstable
Date: Mon, 06 Jun 2016 10:15:06 +0000
Message-ID: <15632.c223919914@nixpkgs.nixlore.dev>
In-Reply-To: <15632@nixpkgs.nixlore.dev>
References: <15632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15632#issuecomment-223919914
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joelmo I haven't tried in a VM, but did try with a new user in which case I have no issues.  Indeed, kwallet needs a password. I wasn't prompted by kwallet because apparently kwallet had an issue.

By the way, I saw @ttuegel reverted frameworks 5.22 in https://github.com/NixOS/nixpkgs/commit/97699529331b3152860ae53f0013d52f9476a086.
What font rendering are you referring to? Is it related to #13519? There the issue was a default variable width font when fixed width was needed (as @joelmo 's log seems to state).
