From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pipelight lacks mozilla plugin
Date: Fri, 09 Dec 2016 14:51:07 +0000
Message-ID: <21004.c266031508@nixpkgs.nixlore.dev>
In-Reply-To: <21004@nixpkgs.nixlore.dev>
References: <21004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21004#issuecomment-266031508
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>According to my information (https://ubuntuforums.org/showthread.php?t=2274467), I need both flash _and_ silverlight. Both are provided by/via pipelight, right? I'm not familiar with this stuff.

We definitely have a separate `flashplayer`.

But maybe pipelight downloads a Windows version and runs it under Wine…

Looking into it, seems to be that the `master` version of `pipelight` 
upstream still contains URLs that give 404.
