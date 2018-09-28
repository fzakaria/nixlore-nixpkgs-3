From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zathura won't build on unstable
Date: Fri, 28 Sep 2018 16:46:22 +0000
Message-ID: <47478.c425496640@nixpkgs.nixlore.dev>
In-Reply-To: <47478@nixpkgs.nixlore.dev>
References: <47478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47478#issuecomment-425496640
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was fixed by #46376 and ce6e72a11cc2f52d6e92224791fe5db7f9e2ecdd. Both are currently in staging and will end up in master in the next staging iteration. 

(FYI the fixes are already available in release-18.09 because the staging iteration was a lot quicker.)
