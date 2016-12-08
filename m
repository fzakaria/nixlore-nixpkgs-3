From: "tari" <tari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdwarf: version the shared object
Date: Thu, 08 Dec 2016 08:42:30 +0000
Message-ID: <20996.c265684731@nixpkgs.nixlore.dev>
In-Reply-To: <20996@nixpkgs.nixlore.dev>
References: <20996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20996#issuecomment-265684731
X-GitHub-Login: tari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There isn't; the upstream Makefile.in includes an install rule, but all it does is echo "No install provided, see comments in the README". 😕
