From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: busybox installs all applets as symlinks by default
Date: Sun, 01 Nov 2015 00:10:14 +0000
Message-ID: <10716.c152782543@nixpkgs.nixlore.dev>
In-Reply-To: <10716@nixpkgs.nixlore.dev>
References: <10716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10716#issuecomment-152782543
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I've already confirmed that the override in the systemPackages works and allows me to adjust the busybox configuration, but that's not the issue. What I'm questioning is if the default busybox configuration is a good fit for most users. My opinion is that it is not because as mentioned before it will mask tools like `ls` and `less` when it is installed. My assumption is that most people will install the busybox package without checking the default configuration first and will end up with a broken environment.
