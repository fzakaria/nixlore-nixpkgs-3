From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proposal: Change the default display manager
Date: Sun, 31 Jan 2016 13:07:30 +0000
Message-ID: <12516.c177497038@nixpkgs.nixlore.dev>
In-Reply-To: <12516@nixpkgs.nixlore.dev>
References: <12516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12516#issuecomment-177497038
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@heydojo Well, that is the heart of the problem. How can we know the specifics of slim incompatibilities/issues when there is no place like an official bugtracker to get that information? 
After some googling it seems that it is related to how slim use pam sessions.  
[Debian bugtracker](https://bugs.debian.org/cgi-bin/pkgreport.cgi?dist=unstable;package=slim) list about 30 slim bugs, 6 classified important, that might never be addressed. (the confirmed important bug was reported in 2009)
