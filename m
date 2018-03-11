From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clean up branches
Date: Sun, 11 Mar 2018 12:38:32 +0000
Message-ID: <36755.c372112313@nixpkgs.nixlore.dev>
In-Reply-To: <36755@nixpkgs.nixlore.dev>
References: <36755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36755#issuecomment-372112313
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or, since git is distributed, those branches need not be pushed to the main repo at all.  For instance, even the staging branches could go into a separate tree (e.g. nixos-staging), like we have for nixos-channels. Then the main repo is for stable, public consumption only.
