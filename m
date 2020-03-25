From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Configuration file formats for JSON, INI, YAML and TOML
Date: Wed, 25 Mar 2020 14:03:46 +0000
Message-ID: <75584.c603857381@nixpkgs.nixlore.dev>
In-Reply-To: <75584@nixpkgs.nixlore.dev>
References: <75584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75584#issuecomment-603857381
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's still things to do, I'll try to get to them soon. This includes:
- Adding an attrset parameter to the generators to support configuring them
- Making the INI format support the `listsAsDuplicateKeys` parameter (seen this being needed twice now)
- Finishing the docs
