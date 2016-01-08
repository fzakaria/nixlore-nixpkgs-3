From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: warning: dumping very large path (> 256 MiB); this may run out of memory
Date: Fri, 08 Jan 2016 17:30:22 +0000
Message-ID: <12243.c170065929@nixpkgs.nixlore.dev>
In-Reply-To: <12243@nixpkgs.nixlore.dev>
References: <12243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12243#issuecomment-170065929
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's actually nothing wrong, really. Just a warning that our implementation isn't very memory-efficient which can cause problems in very rare cases (huge files in /nix/store).
