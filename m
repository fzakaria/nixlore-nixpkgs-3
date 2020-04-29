From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fverb: init at unstable-2020-06-09
Date: Wed, 29 Apr 2020 14:33:00 +0000
Message-ID: <85776.r402728254@nixpkgs.nixlore.dev>
In-Reply-To: <85776@nixpkgs.nixlore.dev>
References: <85776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85776#pullrequestreview-402728254
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looked at the repo, and it looks fairly out-of-date/inactive. Makes me semi wary of packaging this.

Also, in terms of naming, there seems to be some precedent for naming LV2 plugins as ``name-lv2`` or ``name.lv2``. I really don't have much familiarity with this ecosystem, just an observation. See e.g. https://github.com/NixOS/nixpkgs/blob/84cf00f98031e93f389f1eb93c4a7374a33cc0a9/pkgs/applications/audio/ir.lv2/default.nix

It does build locally via ``nixpkgs-review pr 85776``. **Untested**
```
https://github.com/NixOS/nixpkgs/pull/85776
1 package built:
fverb
```
