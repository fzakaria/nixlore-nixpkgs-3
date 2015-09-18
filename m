From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ati-unfree: Cannot build with kernel 4.{2, 3}
Date: Fri, 18 Sep 2015 16:18:39 +0000
Message-ID: <9903.c141497267@nixpkgs.nixlore.dev>
In-Reply-To: <9903@nixpkgs.nixlore.dev>
References: <9903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9903#issuecomment-141497267
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Worked with 4.1.6 for me.

I'm not sure about the amdgpu stuff, AFAIK amdgpu is enabled by default from 4.3 on, right? I guess I will then hop from 4.1 to 4.3 as soon as it is out, and disable the ati-unfree then (yay).
