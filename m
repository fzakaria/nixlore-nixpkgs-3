From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Preview: Emacs enhancements
Date: Mon, 20 Apr 2015 15:28:15 +0000
Message-ID: <7431.c94483769@nixpkgs.nixlore.dev>
In-Reply-To: <7431@nixpkgs.nixlore.dev>
References: <7431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7431#issuecomment-94483769
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just reviewed the ToS, and nothing forbids it. The ToS remarks that you must be legally able to redistribute whatever content you put up. The packages are all open-source just to be on *ELPA, so that's not a problem. However, the ToS also warns that repositories may be suspended for bandwidth use exceeding the typical, so we may want to avoid that. That reduces our options to mirroring somewhere else, or using the MELPA recipes.

I think using the MELPA recipes is not so bad. There seems to be a lot of duplication between MELPA and Marmalade. (ELPA is small and seems to keep old versions around indefinitely, so I don't think we should worry about that.) The reason that stable MELPA is so small seems to be mainly that unstable MELPA has many different plugins from emacswiki that don't have proper, stable versions. Some of the Marmalade packages on MELPA don't seem to have properly tagged Git repositories; I'm not sure what to do about that. If users do want packages in Nixpkgs that aren't in MELPA, we can submit recipe PRs upstream. I don't have a problem being the Debian of Emacs packages! :)
