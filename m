From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [18.09] X-Server fails to start since latest update
Date: Fri, 08 Mar 2019 17:03:15 +0000
Message-ID: <56904.c471001341@nixpkgs.nixlore.dev>
In-Reply-To: <56904@nixpkgs.nixlore.dev>
References: <56904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56904#issuecomment-471001341
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will now test with kernel commit 6964c1d5062de1fb26864f59b41a5ad00f641db9 reverted. Maybe it's a lucky shot.

(More info: I will build starting from the channel generation that worked for me, with kernel 4.14.104 but the one patch reverted.)
