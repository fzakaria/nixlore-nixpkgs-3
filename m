From: "andrewchambers" <andrewchambers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Google compute image build generating empty tarball on btrfs root fs
Date: Sun, 08 Apr 2018 22:51:37 +0000
Message-ID: <38608.c379589294@nixpkgs.nixlore.dev>
In-Reply-To: <38608@nixpkgs.nixlore.dev>
References: <38608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38608#issuecomment-379589294
X-GitHub-Login: andrewchambers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somebody on irc just confirmed they don't get an empty file. I think this might be because my root fs is btrfs.
