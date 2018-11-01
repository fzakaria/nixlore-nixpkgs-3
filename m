From: "iimog" <iimog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zotero can't open pdf/open links
Date: Thu, 01 Nov 2018 20:04:04 +0000
Message-ID: <48814.c435168585@nixpkgs.nixlore.dev>
In-Reply-To: <48814@nixpkgs.nixlore.dev>
References: <48814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48814#issuecomment-435168585
X-GitHub-Login: iimog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 thanks for looking into this. Had the same problem as @teto and can confirm that on my system your solution works. I also added `evince` to the list of `targetPkgs` to have pdfs opened there. I see that this is not the best generic solution. Might it be possible to add just the basics (`xdg_utils`, `coreutils`, `which`) by default and controll additional tools like browser or pdf viewer via overlays? This would probably need documentation... Or maybe provide a default browser/pdf viewer and have it adjustable via overlay?
