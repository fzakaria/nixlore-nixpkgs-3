From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Arrow keys don't work in konsole, yakuake
Date: Fri, 10 Nov 2017 15:02:06 +0000
Message-ID: <29951.c343496092@nixpkgs.nixlore.dev>
In-Reply-To: <29951@nixpkgs.nixlore.dev>
References: <29951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29951#issuecomment-343496092
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also switched to Plasma, where it works.

One thing I think I discovered when trying to debug this is that it is *not* a `TERM` issue, or anything relating to interpretation of escape sequences. Rather than getting uninterpreted escape sequences, it appears that konsole just doesn't get sent the sequences at all.
