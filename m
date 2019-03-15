From: "rimmington" <rimmington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Suspend to RAM gone in 18.09?
Date: Fri, 15 Mar 2019 02:48:25 +0000
Message-ID: <47760.c473139009@nixpkgs.nixlore.dev>
In-Reply-To: <47760@nixpkgs.nixlore.dev>
References: <47760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47760#issuecomment-473139009
X-GitHub-Login: rimmington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could this be #24563? I ran into the same Power Management configuration disabled error, and disabling session restore + restarting the session fixed the issue.
