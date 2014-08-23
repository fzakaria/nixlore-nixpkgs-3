From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive-full fails to install
Date: Sat, 23 Aug 2014 17:02:26 +0000
Message-ID: <3734.c53158779@nixpkgs.nixlore.dev>
In-Reply-To: <3734@nixpkgs.nixlore.dev>
References: <3734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3734#issuecomment-53158779
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The build was not going fine. I waited for it to be finished before and then I got a different error message.

Could you please share the error message _not_ related to your 
interrupting it?

> Additionally, all the messages from 'find' and cp show there is a problem. If it would be working, it would not output those lines.

No there is no actual problem, just a cosmetic one. If anyone cared 
enough to prepare a pull request that would hide these complaints 
without breaking the build (not that hard, actually, just a bit of work
with no clear benefit), it would be fixed, but no one who understands
the build cares.

And I re-checked that in the latest checkout texlive-full does build
(yes, with these same complaints).
