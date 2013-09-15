From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Teamviewer 8: url doesn't include version and updates break the hash
Date: Sun, 15 Sep 2013 14:33:18 +0000
Message-ID: <970.c24472533@nixpkgs.nixlore.dev>
In-Reply-To: <970@nixpkgs.nixlore.dev>
References: <970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/970#issuecomment-24472533
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sun, Sep 15, 2013 at 07:30:47AM -0700, Domen Kožar wrote:

> I haven't found an url that contains version that is officially supported, no idea how we should handle that. Also need to check if it's redistributable.

I pushed my work packaging it because I had it done, before realising that I
didn't want Teamviewer 8 (it wants root access even to run as client).

I don't use this expression, so as for me, it can be removed if it causes any
trouble.
