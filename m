From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/boot: tmpOnTmpfs -> tmpfsOnTmp
Date: Sat, 23 Dec 2017 00:29:38 +0000
Message-ID: <32990.c353695115@nixpkgs.nixlore.dev>
In-Reply-To: <32990@nixpkgs.nixlore.dev>
References: <32990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32990#issuecomment-353695115
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think both variants makes sense grammatically but I slightly prefer the original one. Yes, `tmpfs` is mounted onto `/tmp` directory but the directory contents are actually stored on `tpmfs`. I interpret the `tmp` in the option name as the directory for which `tmpfs` is the underlying storage, not as the mountpoint. Also `tmp on tmpfs` is the term used by other distributions, see https://github.com/NixOS/nixpkgs/pull/17494#issuecomment-249080618.
