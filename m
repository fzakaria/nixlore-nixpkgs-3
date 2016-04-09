From: "SubJunk" <SubJunk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ums 5.4.0 -> 6.2.2
Date: Sat, 09 Apr 2016 21:53:27 +0000
Message-ID: <14555.c207861027@nixpkgs.nixlore.dev>
In-Reply-To: <14555@nixpkgs.nixlore.dev>
References: <14555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14555#issuecomment-207861027
X-GitHub-Login: SubJunk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are always looking to consider different sources of FFmpeg static builds - the one we use is from http://johnvansickle.com/ffmpeg/
Just make sure all the dependencies we need are there, since it's very easy to build a version of FFmpeg that doesn't do everything UMS needs.

We don't have a policy of only using open source dependencies, if that's what unfree means
