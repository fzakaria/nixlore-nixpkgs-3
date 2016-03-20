From: "ben0x539" <ben0x539@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apulse doesnt work w/ skype
Date: Sun, 20 Mar 2016 19:11:08 +0000
Message-ID: <13895.c198994015@nixpkgs.nixlore.dev>
In-Reply-To: <13895@nixpkgs.nixlore.dev>
References: <13895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13895#issuecomment-198994015
X-GitHub-Login: ben0x539
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could Skype depend on 32bit apulse and have a wrapper invoke it directly without having it in the user environment, or does that still conflict with 64bit apulse anyway?

I think a non-functioning Skype being shipped on non-pulseaudio systems is not a great state of affairs even if a solution is in the wiki.
