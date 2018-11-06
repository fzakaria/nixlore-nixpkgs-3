From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcachefs root support
Date: Tue, 06 Nov 2018 06:11:19 +0000
Message-ID: <49671.c436142201@nixpkgs.nixlore.dev>
In-Reply-To: <49671@nixpkgs.nixlore.dev>
References: <49671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49671#issuecomment-436142201
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> mention

Yes, a mention added in an edit won't notify.

> patchset

The only nitpick to the current version I see is an added eol space in nixos/modules/tasks/filesystems/bcachefs.nix. I don't really use bcachefs (I'm waiting for mount performance to improve), but the current version doesn't touch the common infra much, so this LGTM.

I would also move `mkMerge [` to the preceding line and reindent, but that's just a personal preference.
