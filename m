From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bug Fix Bonanza: Triage Vulnerabilities Since 16.03 (Vulnerability Roundup 1)
Date: Mon, 26 Sep 2016 02:20:34 +0000
Message-ID: <18856.c249465501@nixpkgs.nixlore.dev>
In-Reply-To: <18856@nixpkgs.nixlore.dev>
References: <18856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18856#issuecomment-249465501
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

End of day report:
- 95% done
- 37 issues remain
- several PRs in the process of being merged and backported :)
- some of the remaining ones are very difficult to fix ... speaking of which:
1. Testing the HTTP based ones are very difficult to set up :(
2. Pidgin is hard to upgrade :(
3. Waiting on a release from Jasper :)
4. Java 1.6 and 1.7 aren't receiving public bug reports. What should we do?
5. The issues with struts are because it is used in mesos... I'm a bit spooked of upgrading that one :) @cstrahan?

These last few aren't going to be a ton of fun to upgrade I think, but we're so close. Let's finish up!
