From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: tramp: detect wrapped gvfsd-fuse daemon
Date: Thu, 10 Jan 2019 18:13:36 +0000
Message-ID: <53763.c453197443@nixpkgs.nixlore.dev>
In-Reply-To: <53763@nixpkgs.nixlore.dev>
References: <53763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53763#issuecomment-453197443
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it help if we wrap `gvfsd-fuse` with `--argv0` to `gvfsd-fuse` set when calling `makeWrapper`?
