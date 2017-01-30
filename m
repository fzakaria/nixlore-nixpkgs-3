From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Backport Linux 4.9 to release-16.09
Date: Mon, 30 Jan 2017 10:05:17 +0000
Message-ID: <22274.c276022809@nixpkgs.nixlore.dev>
In-Reply-To: <22274@nixpkgs.nixlore.dev>
References: <22274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22274#issuecomment-276022809
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cherry-picked this instead (except for the VirtualBox change because it uses `importJSON`, which I think should not be used - I'll revert it on master).
