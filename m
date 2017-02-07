From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability Roundup 20
Date: Tue, 07 Feb 2017 00:32:54 +0000
Message-ID: <22342.c277860862@nixpkgs.nixlore.dev>
In-Reply-To: <22342@nixpkgs.nixlore.dev>
References: <22342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22342#issuecomment-277860862
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding 389-ds-base, the person who discovered it disagrees that it's really a security issue:

>  This [the CVE description] is incorrect. Only an authenticated user, with *write* access to cn=config, specifically the uiduniq plugin configuration can trigger this. In a default install this is *only* directory manager. If you are directory manager, you can do so many other things, there is no need to trigger an exploit. This is why I deemed this a stability issue, not a security issue. Users who are anonymous or bound from a backend do *not* have access to trigger this. 

From https://fedorahosted.org/389/ticket/48986.
