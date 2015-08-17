From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] htop: patch to (optionally) hide programme paths
Date: Mon, 17 Aug 2015 22:59:51 +0000
Message-ID: <9307.c131987194@nixpkgs.nixlore.dev>
In-Reply-To: <9307@nixpkgs.nixlore.dev>
References: <9307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9307#issuecomment-131987194
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jb55: well, that's... interesting. I have no idea why upstream chose not to merge that.

Ah. It seems to break process names with spaces, for one.
