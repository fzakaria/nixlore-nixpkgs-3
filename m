From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Creation date not shown in Dolphin file manager
Date: Mon, 09 Sep 2019 16:11:02 +0000
Message-ID: <68334.c529553011@nixpkgs.nixlore.dev>
In-Reply-To: <68334@nixpkgs.nixlore.dev>
References: <68334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68334#issuecomment-529553011
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is probably due to using glibc 2.27 still. Someone should try bumping to glibc 2.28 and see if this fixes things.
