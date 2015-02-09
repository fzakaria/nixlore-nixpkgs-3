From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: All stdenvs should have a generic libc attribute
Date: Mon, 09 Feb 2015 04:39:15 +0000
Message-ID: <6221.c73456643@nixpkgs.nixlore.dev>
In-Reply-To: <6221@nixpkgs.nixlore.dev>
References: <6221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6221#issuecomment-73456643
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this is already available as `stdenv.cc.libc`, but perhaps it should be one level up as well?
