From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bison: 3.0.5 -> 3.1
Date: Sat, 01 Sep 2018 09:31:05 +0000
Message-ID: <45843.c417846284@nixpkgs.nixlore.dev>
In-Reply-To: <45843@nixpkgs.nixlore.dev>
References: <45843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45843#issuecomment-417846284
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> , and I think the backwards-incompatible changes won't affect anything here? 

I agree they *shouldn't* affect us according to the desciption. But such "rebuild-everything" changes do sometimes break things in unexpected places, which takes time (and Hydra resources) to sort out. On the other hand, I see no clear benefit of including this in 18.09, so let's not rush it.
