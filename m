From: "clhodapp" <clhodapp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Black screen with amdgpu
Date: Mon, 04 Feb 2019 03:06:59 +0000
Message-ID: <54050.c460119266@nixpkgs.nixlore.dev>
In-Reply-To: <54050@nixpkgs.nixlore.dev>
References: <54050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54050#issuecomment-460119266
X-GitHub-Login: clhodapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same symptoms with the same GPU. I'm using a similar mitigation: booting from an old system profile and checking from time to time to see if the issue has ironed itself out upstream. Personally, I'm tracking the 4.19 kernel in nixpkgs for nixos 18.09.
