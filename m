From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon ec2: Make fetch-ec2-data more robust
Date: Wed, 30 Jul 2014 16:22:34 +0000
Message-ID: <3406.c50639329@nixpkgs.nixlore.dev>
In-Reply-To: <3406@nixpkgs.nixlore.dev>
References: <3406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3406#issuecomment-50639329
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, isn't curl's `--retry` flag supposed to take care of this? Would you happen to have the curl error?
