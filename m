From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust no longer builds from snapshots
Date: Wed, 04 May 2016 12:22:47 +0000
Message-ID: <15199.c216843700@nixpkgs.nixlore.dev>
In-Reply-To: <15199@nixpkgs.nixlore.dev>
References: <15199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15199#issuecomment-216843700
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We do, but currently if you want master, you build master. With this change, you'd have to build stable -> beta -> master. But at least on Linux and OSX, you'd get them from the cache anyway.
