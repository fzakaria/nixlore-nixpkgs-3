From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups: refer systemd service to correct outputs
Date: Thu, 24 Mar 2016 02:56:54 +0000
Message-ID: <14150.c200630803@nixpkgs.nixlore.dev>
In-Reply-To: <14150@nixpkgs.nixlore.dev>
References: <14150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14150#issuecomment-200630803
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hrm. Having this kind of output selection stuff in more and more places under `nixos/` is getting iffy IMHO. Maybe we should really do the one-time pain of reordering `bin` and `out` to be the first outputs and then do `pkg.dev or pkg` for the build-time stuff...
