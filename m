From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get navi10 (RX 5700 XT) amdgpu working
Date: Sun, 15 Sep 2019 04:10:39 +0000
Message-ID: <68809.c531532939@nixpkgs.nixlore.dev>
In-Reply-To: <68809@nixpkgs.nixlore.dev>
References: <68809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68809#issuecomment-531532939
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got it working, hopefully the above branch helps those in the future.

The step were: 

1. get linux-5.3
2. get mesa-19.2
3. load the gpu firmware (see commits)
4. pass llvm9 to mesa 19.2

I'm going to wait for the non-rc releases before I do a PR.
