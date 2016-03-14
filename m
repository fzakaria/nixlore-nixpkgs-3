From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] samba: 4.3.1 -> 4.3.6 for CVE-2015-7560 CVE-2016-0771
Date: Mon, 14 Mar 2016 18:06:54 +0000
Message-ID: <13919.c196447532@nixpkgs.nixlore.dev>
In-Reply-To: <13919@nixpkgs.nixlore.dev>
References: <13919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13919#issuecomment-196447532
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Where is ldb defined? I couldn't find it. 

Sent from my iPhone

> On Mar 14, 2016, at 12:27 PM, Vladimír Čunát notifications@github.com wrote:
> 
> The failure is because it depends on older ldb that is vulnerable.
> 
> —
> Reply to this email directly or view it on GitHub.
