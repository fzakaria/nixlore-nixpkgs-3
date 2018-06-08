From: "ryanfitzsimon" <ryanfitzsimon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vagrant: broken due incorrect bundler version
Date: Fri, 08 Jun 2018 07:31:46 +0000
Message-ID: <36880.c395674980@nixpkgs.nixlore.dev>
In-Reply-To: <36880@nixpkgs.nixlore.dev>
References: <36880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36880#issuecomment-395674980
X-GitHub-Login: ryanfitzsimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bandresen I've just run in to the same issue. You probably want to install [vagrant-libvirt,](https://rubygems.org/gems/vagrant-libvirt) rather than [libvirt](https://rubygems.org/gems/libvirt).
