From: "smolck" <smolck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: libgccjit (for trying gccemacs)
Date: Sun, 01 Mar 2020 14:18:15 +0000
Message-ID: <75288.c593102327@nixpkgs.nixlore.dev>
In-Reply-To: <75288@nixpkgs.nixlore.dev>
References: <75288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75288#issuecomment-593102327
X-GitHub-Login: smolck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AndreaCorallo Thanks for the info! Do you happen to know if there’s a way to tell the libgccjit configure where the header files (which are usually in `/usr/include`) it needs are? Since Nix doesn’t use that directory, I think we’ll either have to find a way to change that directory or use `buildFHSUserEnv` or something similar.
