From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: firefox: enable pulseaudio by default in wrapper
Date: Fri, 09 Feb 2018 19:34:12 +0000
Message-ID: <24012.c364538448@nixpkgs.nixlore.dev>
In-Reply-To: <24012@nixpkgs.nixlore.dev>
References: <24012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24012#issuecomment-364538448
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, well I'm just saying it's *already* included in the closure of firefox so I'm not sure it helps anyone to avoid it in the wrapper.  Doing so seems to only break some setups (non-NixOS pulseaudio users) and nothing else... which is why it seems we might as well help firefox find its libraries.

(I would not suggest this if it wasn't already being included)

Does it help anyone to continue with the current behavior?
