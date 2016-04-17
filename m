From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A simple command to wrap any folder as a nix channel
Date: Sun, 17 Apr 2016 11:36:39 +0000
Message-ID: <14698.c211003873@nixpkgs.nixlore.dev>
In-Reply-To: <14698@nixpkgs.nixlore.dev>
References: <14698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14698#issuecomment-211003873
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, I've commented on that already. However using `NIX_PATH` is quite a different thing from channels. Channels represent a moving target of sorts, similar to other distro (rolling releases), but enhanced with generation timelines. Channels also allow merging of different channels (merging your own private channel too), which is again similar to things like having a PPA in Ubuntu. It's a different kind of workflow. Not content addressable, but still useful for not-so-technical users who are coming from other distros.
