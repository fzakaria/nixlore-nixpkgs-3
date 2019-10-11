From: "spiderbit" <spiderbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.cherrypy fails to build on 19.03
Date: Fri, 11 Oct 2019 16:52:40 +0000
Message-ID: <65333.c541141596@nixpkgs.nixlore.dev>
In-Reply-To: <65333@nixpkgs.nixlore.dev>
References: <65333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65333#issuecomment-541141596
X-GitHub-Login: spiderbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If somebody guarantees that if I find the commit that introduced that bug and revert it and send that as PR it get's accepted I do it. But I doubt that you let me revert a Python upgrade :D

So is stable less supported than master/unstable? again if so I don't get what the point in this branch is if you have to wait 3-x months before you get fixes backported.

Is that official now:
  | nixos-19.09 | 2019-10-11 01:29 | 66 |  
  | nixos-19.09-small | 2019-10-11 12:46 | 72 |  

That should fix the problem I guess...   should be, so I test that and report back, maybe that bug got just fixed by having a new stable branch just today
