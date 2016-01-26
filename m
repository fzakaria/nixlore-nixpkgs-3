From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: EC2 EBS instances use ephemeral disks for /nix unionfs
Date: Tue, 26 Jan 2016 23:04:48 +0000
Message-ID: <12613.c175284777@nixpkgs.nixlore.dev>
In-Reply-To: <12613@nixpkgs.nixlore.dev>
References: <12613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12613#issuecomment-175284777
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You'll need a fairly recent version of NixOS for that attribute to work. I'm not sure whether the normal version currently shipped in `release-15.09` can do it already. I'm pretty sure that `nixopsUnstable` from the `unstable` channel a.k.a. `master` branch can do the necessary resize.
