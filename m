From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amdgpu-pro: 16.40 -> 16.50
Date: Sat, 07 Jan 2017 23:28:46 +0000
Message-ID: <21502.c271117565@nixpkgs.nixlore.dev>
In-Reply-To: <21502@nixpkgs.nixlore.dev>
References: <21502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21502#issuecomment-271117565
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the help.  The logs all look good, I just wanted to double check that it was loading the right version.

> it only works for a few seconds

I had this exact problem with 16.40, so possibly not a regression, but weirdly it seemed to work for me on 16.50.

Overall this should be an improvement for people Polaris GPUs, so I've removed the WIP and have no objection to merging this.
