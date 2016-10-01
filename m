From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] amazon ec2 and ami fixes
Date: Sat, 01 Oct 2016 21:22:43 +0000
Message-ID: <19031.c250938431@nixpkgs.nixlore.dev>
In-Reply-To: <19031@nixpkgs.nixlore.dev>
References: <19031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19031#issuecomment-250938431
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I do a lot of EC2 instances in private VPCs with no internet connectivity so 8.8.8.8 won't work there

> On Oct 1, 2016, at 08:16, Graham Christensen notifications@github.com wrote:
> 
> I'm a bit wary of the static use of 8.8.8.8 and wonder if there is a better solution / something we're missing. I'm hoping @rbvermaa takes a gander at this, he uses these codepaths extensively.
> 
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub, or mute the thread.
