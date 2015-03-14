From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Samba: reduce bloat by linking dynamically
Date: Sat, 14 Mar 2015 14:34:03 +0000
Message-ID: <110.c80510020@nixpkgs.nixlore.dev>
In-Reply-To: <110@nixpkgs.nixlore.dev>
References: <110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110#issuecomment-80510020
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, exactly. Light is just nicer in the sense that you have far fewer
dependencies.
On Mar 14, 2015 6:17 AM, "Vladimír Čunát" notifications@github.com wrote:

> @wkennington https://github.com/wkennington: any ideas about this
> issue? I see the size of samba is ~72MB currently, and we also have
> samba_light with ~113MB size (and less dependencies). I suspect that not
> supplying some dependencies forces samba to pack more stuff in, so it isn't
> really clear which is lighter (perhaps depending on other installed
> packages).
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/110#issuecomment-80457008.
