From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-bootstrap-tools: preserve coreutils symlinks
Date: Tue, 06 Mar 2018 13:07:59 +0000
Message-ID: <36364.c370775575@nixpkgs.nixlore.dev>
In-Reply-To: <36364@nixpkgs.nixlore.dev>
References: <36364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36364#issuecomment-370775575
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tarball compression masked the worst of this, but still this is easier on the compressor (much faster to bundle the tools) and the unpacked path is much smaller before/without nix store hard-link optimization.
