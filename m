From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xen: polarssl extfile vulnerable to CVE-2015-1182
Date: Tue, 23 Feb 2016 20:11:40 +0000
Message-ID: <6568.c187882780@nixpkgs.nixlore.dev>
In-Reply-To: <6568@nixpkgs.nixlore.dev>
References: <6568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6568#issuecomment-187882780
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks,

I had a quick look. http://xenbits.xensource.com/xen-extfiles/ doesn't distribute a new version. I suppose we need a subscription with them to get the proper version ?

https://security-tracker.debian.org/tracker/CVE-2015-1182 doesn't come with a patch for 1.1.4.

/cc @mixis @ts468 for more insights
