From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Configure NixOS from EC2 user-data
Date: Wed, 29 Apr 2015 14:03:04 +0000
Message-ID: <7370.c97437043@nixpkgs.nixlore.dev>
In-Reply-To: <7370@nixpkgs.nixlore.dev>
References: <7370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7370#issuecomment-97437043
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cstrahan there's a script somewhere in the nixpkgs source tree, but I've been using https://gist.github.com/copumpkin/6df9c50630ed5fc5abb5 with a self-signed cert. There's a few different ways to build an AMI but I'm using a fairly simple S3-based instance store one.
