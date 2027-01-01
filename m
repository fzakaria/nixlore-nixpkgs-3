From: "0x48piraj" <0x48piraj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cef-binary: pick the highest stable version
Date: Fri, 01 Jan 2027 22:31:49 +0000
Message-ID: <604784.c8292538276@nixpkgs.nixlore.dev>
In-Reply-To: <604784@nixpkgs.nixlore.dev>
References: <604784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604784#issuecomment-8292538276
X-GitHub-Login: 0x48piraj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thunze could you take a look at this one? The CEF 158 bump in #610285 depends on it.

CEF's first stable entry is now 150.0.26. Without this change `update.sh` would propose a downgrade from 151.3.16.
