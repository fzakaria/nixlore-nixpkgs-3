From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam: OpenGL seems to have been accidentally broken
Date: Sat, 14 Mar 2015 23:36:16 +0000
Message-ID: <6812.c80761416@nixpkgs.nixlore.dev>
In-Reply-To: <6812@nixpkgs.nixlore.dev>
References: <6812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6812#issuecomment-80761416
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`glxinfo` works within the environment, and `echo $LD_LIBRARY_PATH` yields correct values. Do you have latest master or have you cherry-picked things (maybe you've forgotten to pick previous commits)?
