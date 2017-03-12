From: "xvapx" <xvapx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clementine refuses to install because dependency libplist-1.12 is marked as insecure
Date: Sun, 12 Mar 2017 23:29:45 +0000
Message-ID: <23696.c285986797@nixpkgs.nixlore.dev>
In-Reply-To: <23696@nixpkgs.nixlore.dev>
References: <23696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23696#issuecomment-285986797
X-GitHub-Login: xvapx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see that @grahamc did already contact them. 
As you can see in [issue 96](https://github.com/libimobiledevice/libplist/issues/96), @grahamc did even offer to help. 
In the meantime, with this patch, at least we are able to build clementine without ipod support to avoid depending on libplist.
It can easily be activated back if anybody wants to have ipod support, even if it is insecure.
