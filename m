From: "chexxor" <chexxor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker support
Date: Thu, 29 May 2014 21:43:33 +0000
Message-ID: <1088.c44589313@nixpkgs.nixlore.dev>
In-Reply-To: <1088@nixpkgs.nixlore.dev>
References: <1088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1088#issuecomment-44589313
X-GitHub-Login: chexxor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CMCDragonkai I haven't heard of a successful containerized NixOS instance yet.

I've spent some time working on it a month or two ago, and I got pretty close. I had a TTY in the Docker container, but no commands worked. I think the activation scripts didn't run. I got busy with other stuff, so I haven't tried since.

I was trying to build a fresh image using a similar process used to build the Live CD. Eelco suggested another method: try creating a container using the `nixos-container` command, then convert that into a Docker image. I tried that, but I couldn't get that command to spawn a working NixOS container, so I gave that one up also.
