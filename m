From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS taskserver module seems completely broken
Date: Thu, 16 Feb 2017 10:41:13 +0000
Message-ID: <22846.c280296186@nixpkgs.nixlore.dev>
In-Reply-To: <22846@nixpkgs.nixlore.dev>
References: <22846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22846#issuecomment-280296186
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What is the evaluation error you got when you were manually specify keys?

I fixed a few days ago in bfd7fe8ba5b1b3ae5015f23bcb3ccd64bb708836. I've since managed to switch to a NixOS configuration that uses manual keying, but task server won't start in that setup.
