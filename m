From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 5.1.26 -> 5.2.0
Date: Tue, 31 Oct 2017 15:10:27 +0000
Message-ID: <31037.c340793347@nixpkgs.nixlore.dev>
In-Reply-To: <31037@nixpkgs.nixlore.dev>
References: <31037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31037#issuecomment-340793347
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aszlig Can you check out the guest additions build? I made some changes but it's trying to build vboxvideo and can't... I am unsure why, there does not seem to be a Makefile for it... Just skipping it sounds like a bad idea :D
