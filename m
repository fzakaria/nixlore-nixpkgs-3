From: "bennyandresen" <bennyandresen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vagrant: broken due incorrect bundler version
Date: Sun, 25 Mar 2018 13:31:40 +0000
Message-ID: <36880.c375970763@nixpkgs.nixlore.dev>
In-Reply-To: <36880@nixpkgs.nixlore.dev>
References: <36880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36880#issuecomment-375970763
X-GitHub-Login: bennyandresen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vagrant is installed as a system package according to your overlay post.

And then it's straight up as a user: `vagrant plugin install libvirt`
Running this in the above nix-shell doesn't change the error.

Also it's not in a project, it's in $HOME without a `Gemfile`, `Vagrantfile` and I've run `rm -rf ~/{.vagrant*,.gem}` first for a clean profile.

I am running 18.03 for other reasons, which may be the difference?
