From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] virtualbox-image module: autoresize root
Date: Wed, 17 Feb 2016 16:15:11 +0000
Message-ID: <12625.c185278423@nixpkgs.nixlore.dev>
In-Reply-To: <12625@nixpkgs.nixlore.dev>
References: <12625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12625#issuecomment-185278423
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've hit a snag: making the inclusion of the new grow-image module conditional on `config.ec2.hvm` for the EC2 image causes an infinite recursion. I'm guessing that's unavoidable without adding an option, but  I'm unsure what it should be called.
