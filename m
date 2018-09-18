From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] AMDGPU-PRO 17.40 -> 18.03 for use with 4.18 kernel
Date: Tue, 18 Sep 2018 12:46:10 +0000
Message-ID: <46765.c422377845@nixpkgs.nixlore.dev>
In-Reply-To: <46765@nixpkgs.nixlore.dev>
References: <46765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46765#issuecomment-422377845
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only thing I have to go on now is some errors from LD_DEBUG=files:

> /run/lib/x86_64-linux-gnu/dri/amdgpu_dri.so: error: symbol lookup error: undefined symbol: eglCreateImage (fatal)

I'm not sure what that's about though, because libEGL does seem to export that symbol, and it looks like it gets loaded correctly.
