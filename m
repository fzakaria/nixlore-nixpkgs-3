From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS managing ZFS data sets with spaces in the name
Date: Fri, 15 Sep 2017 16:22:42 +0000
Message-ID: <29273.c329830728@nixpkgs.nixlore.dev>
In-Reply-To: <29273@nixpkgs.nixlore.dev>
References: <29273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29273#issuecomment-329830728
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I simply renamed the data set to remove the space and everything worked properly. I had experimented around with a few different ways of escaping text and nothing seemed to work. I'm guessing code needs to be written for additional checks on what NixOS generates for an /etc/fstab or whatever.

Sorry I couldn't be of more help.
