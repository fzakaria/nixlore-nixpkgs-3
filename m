From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yabar: test and module are broken
Date: Thu, 20 Sep 2018 09:39:06 +0000
Message-ID: <46899.c423114603@nixpkgs.nixlore.dev>
In-Reply-To: <46899@nixpkgs.nixlore.dev>
References: <46899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46899#issuecomment-423114603
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a short look at this yesterday, but I was way too tired to fix this.

Thanks a lot for finding the cause for the broken test, I'm still not sure why it succeeded from time to time though.

I found several segfaults when using `yabar` (I only use `yabar-unstable` which works **wayy** better), so I never noticed :/

I'll implement a warning in the module which recommends to use `yabar-unstable` for now and links to several issues upstream, let's see if this fixes the issue :)
