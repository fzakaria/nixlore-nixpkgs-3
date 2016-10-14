From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Illegal Instruction: 4 on macOS 10.12 Sierra
Date: Fri, 14 Oct 2016 22:46:38 +0000
Message-ID: <17372.c253937716@nixpkgs.nixlore.dev>
In-Reply-To: <17372@nixpkgs.nixlore.dev>
References: <17372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17372#issuecomment-253937716
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, sorry, nixpkgs doesn't really get official releases. We have an automated build/test process on hydra.nixos.org that will update a channel when things succeed. It looks like it hasn't updated yet so I'm not sure a full reinstall will help you yet, but it should fairly soon.
