From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam: Add logFailures option for adding pam_tally to su
Date: Wed, 14 May 2014 18:10:27 +0000
Message-ID: <2644.c43116556@nixpkgs.nixlore.dev>
In-Reply-To: <2644@nixpkgs.nixlore.dev>
References: <2644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2644#issuecomment-43116556
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same goes for /var/log/wtmp. That place is just the most used by other
distros and the default looked by shadow. I don't think there's a reason to
change.

On Wed, May 14, 2014 at 6:32 PM, wmertens notifications@github.com wrote:

> is faillog a flat file db? Shouldn't it be in /var/db then?
> 
> —
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/pull/2644#issuecomment-43104176
> .

## 

www.debian.org - The Universal Operating System
