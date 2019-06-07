From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrading EC2 from 18.09 to 19.03 fails
Date: Fri, 07 Jun 2019 15:09:16 +0000
Message-ID: <62824.c499922474@nixpkgs.nixlore.dev>
In-Reply-To: <62824@nixpkgs.nixlore.dev>
References: <62824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62824#issuecomment-499922474
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a workaround(?), I created a symlink `/dev/xvda` that points to `/dev/nvme0n1`. I have no idea whether this really works or makes sense, but at least I got rid of the error/warning. Still, I don't understand why this had suddenly broken.
