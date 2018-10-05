From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: patch scripts
Date: Fri, 05 Oct 2018 04:54:33 +0000
Message-ID: <37316.c427246062@nixpkgs.nixlore.dev>
In-Reply-To: <37316@nixpkgs.nixlore.dev>
References: <37316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37316#issuecomment-427246062
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am running qutebrowser with this patch. I was trying to use qute-pass but got this:
 ```
Process stderr:
unable to cache TLDs in file /nix/store/1wm58703hg8y59dfw70lp5abdiq08h0j-python3.6-tldextract-2.2.0/lib/python3.6/site-packages/tldextract/.tld_set: [Errno 30] Read-only file system: '/nix/store/1wm58703hg8y59dfw70lp5abdiq08h0j-python3.6-tldextract-2.2.0/lib/python3.6/site-packages/tldextract/.tld_set'
No pass candidates for URL 'https://www.amazon.com/ap/signin' found!
```
I am not sure if it's an error or warning (not being able to cache tlds should not be an error), in the end I have to rework my pass store to make it work with qute-pass so I am unsure if I will keep using it. Just wanted to mention it.
