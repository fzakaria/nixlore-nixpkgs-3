From: "mainrs" <mainrs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: add option for silent boot
Date: Wed, 19 Jan 2022 11:49:20 +0000
Message-ID: <32555.c1016391349@nixpkgs.nixlore.dev>
In-Reply-To: <32555@nixpkgs.nixlore.dev>
References: <32555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32555#issuecomment-1016391349
X-GitHub-Login: mainrs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~taking a look at the stage-1 script: how does the [@verbose@](https://github.com/NixOS/nixpkgs/pull/108294/files) placeholder/flag work? I've never seen that syntax before.~~

I've opened a draft PR to fix this in stage 2 as well. This still needs one change. Would be great if someone could look over it!
