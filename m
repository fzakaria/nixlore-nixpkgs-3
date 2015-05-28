From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Waking from suspend did not work
Date: Thu, 28 May 2015 18:43:31 +0000
Message-ID: <7271.c106562875@nixpkgs.nixlore.dev>
In-Reply-To: <7271@nixpkgs.nixlore.dev>
References: <7271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7271#issuecomment-106562875
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I get this issue from time to time (today, for example), but not on every wake from suspend. Something like 1/10 or 1/15 wakeups fail. _Sometimes_, though, I can log in via SSH, so it _seems_ that the graphics driver is the problem. But most of the times I cannot even ping the machine.
