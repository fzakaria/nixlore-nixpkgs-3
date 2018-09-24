From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glfw broken after move to libglvnd for opengl
Date: Mon, 24 Sep 2018 12:24:56 +0000
Message-ID: <46423.c423956737@nixpkgs.nixlore.dev>
In-Reply-To: <46423@nixpkgs.nixlore.dev>
References: <46423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46423#issuecomment-423956737
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, Sep 24, 2018 at 01:59:21AM -0700, Jörg Thalheim wrote:

> Do we need this in 18.09 as well?
> 

I feel it good idea (is a minor version update, no major bump), and
looks no breakages from it (At least firefox built ok and runs on it.
I tested only switch on my test host, not full reboot after switch).

But I can't prove, if it still need full paths everywhere or not.
(I have some doubts about `libgl-path.patch` vs hardwire full paths to
libraries). Need find something, using epoxy and not glfw as test
subject.
