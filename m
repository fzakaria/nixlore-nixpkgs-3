From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sane: Fix evaluation on ARM.
Date: Sat, 07 Feb 2015 15:39:08 +0000
Message-ID: <6216.c73369041@nixpkgs.nixlore.dev>
In-Reply-To: <6216@nixpkgs.nixlore.dev>
References: <6216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6216#issuecomment-73369041
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We also have services which list actual packages inside the default, in my particular case, I seem to be hitting `pkgs.jdk` in `services.jenkins.packages`. Note that in this case this is turned into a package name in the resulting documentation ("openjdk-7u65b32").
