From: "mogorman" <mogorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VBoxManage should be suid when hardening is enabled
Date: Sat, 20 Jan 2018 09:06:56 +0000
Message-ID: <12005.c359157514@nixpkgs.nixlore.dev>
In-Reply-To: <12005@nixpkgs.nixlore.dev>
References: <12005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12005#issuecomment-359157514
X-GitHub-Login: mogorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had this problem when trying to use nixops and spining up a vm. i get the kernel driver not accessible even if I have hardening disabled. I am able to start Virtualbox and the vm by hand though.
