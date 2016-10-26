From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add libcxxStdenv attribute to recent llvm package sets
Date: Wed, 26 Oct 2016 15:43:25 +0000
Message-ID: <19859.c256388562@nixpkgs.nixlore.dev>
In-Reply-To: <19859@nixpkgs.nixlore.dev>
References: <19859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19859#issuecomment-256388562
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah 3.8 added a bunch of include_next calls that were painful for a while. For me it caused a bunch of pain a while back due to a bug in the cc-wrapper. Not sure if this is similar...

> On Oct 26, 2016, at 06:42, Shea Levy notifications@github.com wrote:
> 
> Ah! libc++'s math.h has #include_next . So it should come first.
> 
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub, or mute the thread.
