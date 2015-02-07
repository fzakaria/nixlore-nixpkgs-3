From: "boronine" <boronine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Change download URL for IDEA editor
Date: Sat, 07 Feb 2015 10:49:30 +0000
Message-ID: <6211.c73359339@nixpkgs.nixlore.dev>
In-Reply-To: <6211@nixpkgs.nixlore.dev>
References: <6211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6211#issuecomment-73359339
X-GitHub-Login: boronine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're right about download-ln, I tested on my VPS and the files are consistent. (download-ln does not provide https://download-ln.jetbrains.com/idea/ideaIC-14.0.3.tar.gz.sha256, however, seems that download.jetbrains.com is more kosher)

I'm not sure what you mean about the sha being the same as the one in the current expression, though. When I download the community edition tarball manually and run sha256sum on it, I get `167384bfb2a1a53658cf7e069f666ff05c6a737c4bcc4145a4034ea8dabf8c07`, not `01wcpzdahkh3li2l3k2bgirnlp7hdxk9y1kyrxc3d9d1nazq8wqn`. What am I missing?
