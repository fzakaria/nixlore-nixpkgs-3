From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hostname error check for fetch-ec2 job
Date: Tue, 02 Jun 2015 14:26:12 +0000
Message-ID: <8126.c107972399@nixpkgs.nixlore.dev>
In-Reply-To: <8126@nixpkgs.nixlore.dev>
References: <8126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8126#issuecomment-107972399
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rbvermaa when I was just building an image (run that VM test in [my PR](https://github.com/NixOS/nixpkgs/pull/8013)) it wasn't getting run because nothing building the image was explicitly setting hostname to be empty, so it defaulted to `nixos` and skipped the hostname code.
