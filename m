From: "sondr3" <sondr3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jump: init at 0.23.0
Date: Wed, 01 May 2019 15:23:22 +0000
Message-ID: <60631.c488313536@nixpkgs.nixlore.dev>
In-Reply-To: <60631@nixpkgs.nixlore.dev>
References: <60631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60631#issuecomment-488313536
X-GitHub-Login: sondr3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I'm not sure what my `$HOME` is when I build, I'm installing with `nix-env -f . -i jump` in my `nixpkgs` directory, are you doing something other than that? And it happens when I try to run the [binary](https://github.com/NixOS/nixpkgs/pull/60631/files#diff-50b2060937e50c9c0360fd4f895132acR22), it tries to access the configuration directory that `jump` uses I think and I get the error. If I uncomment any of those lines it works fine.
