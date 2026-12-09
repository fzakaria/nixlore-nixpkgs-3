From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snowflake-cli: 3.33.0 -> 3.36.0
Date: Wed, 09 Dec 2026 18:56:49 +0000
Message-ID: <598869.c7562338414@nixpkgs.nixlore.dev>
In-Reply-To: <598869@nixpkgs.nixlore.dev>
References: <598869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598869#issuecomment-7562338414
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209185649.EpAW3AC0zqfvTIMZ5mlW65I9NE62BHX1AjJMwPrvUWI@z>

> > > 
> > 
> > 
> > Apple's file systems are case-sensitive by default ("Filename" and "filename" can co-exist as different files) while the common Linux filesystems ignore case ("Filesystem" and "filesystem" refer to the same file.)
> 
> Huh ain't this flipped?

Well, nuts. Yes, it's flipped; APFS defsults to case-insensitive, Linux defaults to case-sensitive.
