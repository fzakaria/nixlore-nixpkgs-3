From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-smi only reporting 3/4 GPUs while Ubuntu reports 4/4 GPUs
Date: Thu, 21 Nov 2019 00:26:51 +0000
Message-ID: <73804.c556613582@nixpkgs.nixlore.dev>
In-Reply-To: <73804@nixpkgs.nixlore.dev>
References: <73804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73804#issuecomment-556613582
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@coreyoconnor I can try that and report later. But I would like to know how to achieve what @eadwu mentions. How do I get the intel onboard VGA working while having the nvidia driver activated for only compute for the 4 GPUs? Consider that I'm not even able to get xserver properly started atm.

So this bug is actually 2 things:

1. How do I get xserver started 
2. Why is there only 3/4 gpus reported

Perhaps if 1. gets solved, then 2. gets solved too.

Note that I have of course used this kind of configuration for many other workstations that have GPUs as well and I've never had a problem in starting xserver until now.
