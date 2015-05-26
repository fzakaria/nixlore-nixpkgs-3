From: "joamaki" <joamaki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VMWare tools doesn't support shared folders
Date: Tue, 26 May 2015 09:44:43 +0000
Message-ID: <7995.c105468763@nixpkgs.nixlore.dev>
In-Reply-To: <7995@nixpkgs.nixlore.dev>
References: <7995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7995#issuecomment-105468763
X-GitHub-Login: joamaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking into it, but it's not totally trivial. Will need some patches to make it work on newer kernels. I'll try to make it optional and disabled by default as not everyone needs it.
