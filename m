From: "sigma" <sigma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: add download url
Date: Fri, 25 Dec 2015 18:39:50 +0000
Message-ID: <11942.c167256789@nixpkgs.nixlore.dev>
In-Reply-To: <11942@nixpkgs.nixlore.dev>
References: <11942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11942#issuecomment-167256789
X-GitHub-Login: sigma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I'm not sure. Yesterday I started rebuilding some stuff out of the 15.09 branch, and it tried to access https://launchpad.net/mesa/trunk/10.6.7/+download/mesa-10.6.7.tar.xz, which doesn't exist (possibly never existed)

According to https://launchpad.net/mesa/trunk/+index?batch=150 it seems history stopped at 10.4.7 as far as launchpad is concerned. Not sure I understand why, but that doesn't look like a very good source of truth
