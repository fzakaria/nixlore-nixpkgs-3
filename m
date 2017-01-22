From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cataract: init at 1.1.0 and HEAD
Date: Sun, 22 Jan 2017 05:41:54 +0000
Message-ID: <21307.c274310621@nixpkgs.nixlore.dev>
In-Reply-To: <21307@nixpkgs.nixlore.dev>
References: <21307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21307#issuecomment-274310621
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you use version numbers that look as such to nix? e.g., `1.1.0` (without the leading `v`) and `1.90.0` (instead of a lengthy hash). Otherwise, the so-called version is interpreted as being part of the name.

You can add `darwin` to the `meta.platforms` attribute.
