From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libarchive: Don't use github for patches
Date: Wed, 19 Mar 2014 07:13:42 +0000
Message-ID: <1983.c38023370@nixpkgs.nixlore.dev>
In-Reply-To: <1983@nixpkgs.nixlore.dev>
References: <1983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1983#issuecomment-38023370
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I like the idea of hosting the patches outside of the nixpkgs repo since internal hosting pollutes the repo once the patches are no longer used. I suppose it would be nice to use the *.diff as long as it is deterministic.
