From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VSCode: No such file or directory with User Env
Date: Wed, 17 Apr 2019 20:39:36 +0000
Message-ID: <59725.c484252530@nixpkgs.nixlore.dev>
In-Reply-To: <59725@nixpkgs.nixlore.dev>
References: <59725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59725#issuecomment-484252530
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In terms of conflicts, `meta.priority` could be used, though it would be better to figure out which packages are causing the conflict before adding the attribute randomly.
