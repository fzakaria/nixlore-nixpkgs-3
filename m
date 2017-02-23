From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixpkgs: allow packages to be marked insecure (reverted)
Date: Thu, 23 Feb 2017 16:45:01 +0000
Message-ID: <22890.c282048548@nixpkgs.nixlore.dev>
In-Reply-To: <22890@nixpkgs.nixlore.dev>
References: <22890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22890#issuecomment-282048548
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There will be nontrivial conflicts with https://github.com/NixOS/nixpkgs/pull/22277, but never mind that.  I need to find time to fix the performance regression in there first.

Alternatively, I could split up a move-code-out part and merge that &ndash; that's what conflicts with this and it has no performance impact.
