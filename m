From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: peek fails when rendering GIF
Date: Wed, 27 Mar 2019 14:28:22 +0000
Message-ID: <58433.c477181022@nixpkgs.nixlore.dev>
In-Reply-To: <58433@nixpkgs.nixlore.dev>
References: <58433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58433#issuecomment-477181022
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed lots of reports upstream of issues like this.
I feel like they all could be using a too recent vala version for this application.

So I was able to reproduce this issue, but after compiling with a pinned `vala_0_40` the issue ceased
![Peek 2019-03-27 10-25](https://user-images.githubusercontent.com/28888242/55083978-d0279d00-507a-11e9-9c6b-0ffa57102c89.gif)
##### gif I recorded with success
