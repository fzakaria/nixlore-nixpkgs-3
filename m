From: "mrkkrp" <mrkkrp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pwsafe stopped working
Date: Fri, 13 Apr 2018 15:28:26 +0000
Message-ID: <38727.c381172009@nixpkgs.nixlore.dev>
In-Reply-To: <38727@nixpkgs.nixlore.dev>
References: <38727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38727#issuecomment-381172009
X-GitHub-Login: mrkkrp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found out what is going on. I used pwsafe database created by another compatible program and that worked. But then I added an entry using this `pwsafe` and after that I'm having this issue.
With new database it works. As well as with an older backup.
