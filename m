From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Completely freezes when shutting down / rebooting / logging out
Date: Mon, 14 May 2018 19:17:18 +0000
Message-ID: <40388.c388931331@nixpkgs.nixlore.dev>
In-Reply-To: <40388@nixpkgs.nixlore.dev>
References: <40388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40388#issuecomment-388931331
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Pauan I expect that NixOS Unstable is unstable, because the code has not been vetted by Intel to work yet. For example, for my kernel version Intel has never released a version that is supposed to work with it. 

As such I cannot expect it to work. Kernel 4.14.4 would be a version that should work, for example.
