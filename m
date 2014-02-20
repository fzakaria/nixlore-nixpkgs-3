From: "sergei-mironov" <sergei-mironov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitk crashes xserver (with intel video drivers)
Date: Thu, 20 Feb 2014 07:19:58 +0000
Message-ID: <1783.c35595003@nixpkgs.nixlore.dev>
In-Reply-To: <1783@nixpkgs.nixlore.dev>
References: <1783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1783#issuecomment-35595003
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, reverting the video-intel in https://github.com/NixOS/nixpkgs/commit/aea043aec0d716b87b4901c6fa977cb3d603460e doesn't help in my case. I've cherry-picked the commit to my branch and tested the system. Gitk still crashes the xserver.
