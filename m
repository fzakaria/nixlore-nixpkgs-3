From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] makeWrapper: accept `--argv0` flag
Date: Sun, 30 Aug 2015 21:41:19 +0000
Message-ID: <9562.c136197011@nixpkgs.nixlore.dev>
In-Reply-To: <9562@nixpkgs.nixlore.dev>
References: <9562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9562#issuecomment-136197011
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, by "unchanged" (during wrapping) I meant what firefox needs &ndash; i.e. if you wrap a symlink, you will still get the original `$0` and not some `.foo-wrapped`.
