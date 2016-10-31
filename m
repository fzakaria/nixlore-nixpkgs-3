From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us: crash on meeting start
Date: Mon, 31 Oct 2016 12:04:13 +0000
Message-ID: <20008.c257277059@nixpkgs.nixlore.dev>
In-Reply-To: <20008@nixpkgs.nixlore.dev>
References: <20008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20008#issuecomment-257277059
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm, so updating zoom is not as easy as I had thought. I know nothing about Qt, so I am not sure what to do about it. Hopefully, somebody else can jump in.

One thing I found is that the URL needs to be changed to `https://d11yldzmag5yn.cloudfront.net/prod/2.0.70790.1031/zoom_x86_64.tar.xz`.
