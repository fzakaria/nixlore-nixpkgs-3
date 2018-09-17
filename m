From: "washort" <washort@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] AMDGPU-PRO 17.40 -> 18.03 for use with 4.18 kernel
Date: Mon, 17 Sep 2018 19:49:59 +0000
Message-ID: <46765.c422146744@nixpkgs.nixlore.dev>
In-Reply-To: <46765@nixpkgs.nixlore.dev>
References: <46765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46765#issuecomment-422146744
X-GitHub-Login: washort
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the kernel version and the amdgpu-pro version take the same args, actually.

I've fixed that and hit some other missing symbols that I'm not sure what to do about.
