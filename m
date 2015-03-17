From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix TigerVNC
Date: Tue, 17 Mar 2015 20:12:57 +0000
Message-ID: <6852.c82577653@nixpkgs.nixlore.dev>
In-Reply-To: <6852@nixpkgs.nixlore.dev>
References: <6852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6852#issuecomment-82577653
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, that's weird. I believe any command failing withing the builder _should_ make the whole build fail (unless one uses techniques like `maybe-failing-command || true`). I'd consider it a stdenv bug, most likely. I'll investigate it later, as it isn't really important for this PR in particular.
