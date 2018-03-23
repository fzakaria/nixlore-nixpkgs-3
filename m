From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libdvdread: 5.0.3 -> 6.0.0
Date: Fri, 23 Mar 2018 05:15:31 +0000
Message-ID: <37662.c375547625@nixpkgs.nixlore.dev>
In-Reply-To: <37662@nixpkgs.nixlore.dev>
References: <37662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37662#issuecomment-375547625
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!

This changes the API surface a little (https://code.videolan.org/videolan/libdvdread/blob/master/NEWS) and so it might cause dependent programs to fail to build. 

I'll figure out how to get ofBorg to test that…
