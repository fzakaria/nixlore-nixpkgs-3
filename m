From: "michalpalka" <michalpalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xen_4_8: init at 4.8.1
Date: Tue, 27 Jun 2017 11:58:10 +0000
Message-ID: <26492.c311336600@nixpkgs.nixlore.dev>
In-Reply-To: <26492@nixpkgs.nixlore.dev>
References: <26492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26492#issuecomment-311336600
X-GitHub-Login: michalpalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> Is the idea to use ipxe packaged separately?
>
>Yes, to make xen-light even lighter.

I'll create an issue.
>> Actually, this code has since been dropped from the PR–see comment below, which I reproduce here:
>
>No, I just fetched this branch and its still there.

It seems that I have dropped the reference to the patch, but not the patch itself–sorry for that, I will fix it.
> Also the tabs in xen-dom0.nix are still there.

That's right–I'll fix it too.
