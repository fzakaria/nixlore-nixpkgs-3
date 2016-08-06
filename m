From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Amdgpu error - X11 initialization failed
Date: Sat, 06 Aug 2016 18:36:02 +0000
Message-ID: <17504.c238038419@nixpkgs.nixlore.dev>
In-Reply-To: <17504@nixpkgs.nixlore.dev>
References: <17504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17504#issuecomment-238038419
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mounium: contents of `/var/log/X.0.log` tends to be useful to debug X problems, assuming the startup gets far enough to create it. (EDIT: at a quick glance, I see nothing suspicious in the logs you posted.)
