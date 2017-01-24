From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Bye bye MD5
Date: Tue, 24 Jan 2017 18:57:39 +0000
Message-ID: <22101.c274900595@nixpkgs.nixlore.dev>
In-Reply-To: <22101@nixpkgs.nixlore.dev>
References: <22101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22101#issuecomment-274900595
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd say we assert on MD5 without an escape hatch and add it to the 17.03 release notes; if someone really wants to use MD5 they can patch nixpkgs themselves.

I also think it's be nice to remove MD5 from Nix itself.
