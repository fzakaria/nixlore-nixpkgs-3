From: "freeman42x" <freeman42x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jetbrains.rider: debug mode doesn't work cause of hard-coded path to 'stat'
Date: Thu, 10 May 2018 11:43:08 +0000
Message-ID: <37251.c388030289@nixpkgs.nixlore.dev>
In-Reply-To: <37251@nixpkgs.nixlore.dev>
References: <37251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37251#issuecomment-388030289
X-GitHub-Login: freeman42x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@svsdep For me Rider can not even open solution files - it shows as permanently loading.
I symlinked `stat` to see if that fixes the debugging issue but it just runs in another error.
