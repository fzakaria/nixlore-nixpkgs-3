From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: write our hostname to /etc/hosts
Date: Sat, 03 Sep 2016 14:49:47 +0000
Message-ID: <18183.c244550624@nixpkgs.nixlore.dev>
In-Reply-To: <18183@nixpkgs.nixlore.dev>
References: <18183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18183#issuecomment-244550624
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra , `myhostname` is definitely not doing its job when the hostname is a fully qualified name.

Would you be open to working around it by adding the hostname to `/etc/hosts`?
