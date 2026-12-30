From: "ninelore" <ninelore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release.nix: restore devenv and cachix as channel blockers
Date: Wed, 30 Dec 2026 12:12:20 +0000
Message-ID: <609195.r6559991760@nixpkgs.nixlore.dev>
In-Reply-To: <609195@nixpkgs.nixlore.dev>
References: <609195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609195#pullrequestreview-6559991760
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230121220.d2bUMDTRPZ9jqlOUnGYt9LkVbWl5NQJXu9Qj-2F0fUs@z>

Changes requested.

IMO channel blockers should only be stuff that could actually result in bricked NixOS installs or similar serious headaches. 

More channels blockers mean more reasons that can delay channel updates and by extension security patches... in this age and timeline? No thanks
