From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon ec2: Make fetch-ec2-data more robust
Date: Tue, 05 Aug 2014 13:15:05 +0000
Message-ID: <3406.c51195125@nixpkgs.nixlore.dev>
In-Reply-To: <3406@nixpkgs.nixlore.dev>
References: <3406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3406#issuecomment-51195125
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applied. Would still be better to use a retry loop around curl though, since wget adds ~20 MiB to the system closure.
