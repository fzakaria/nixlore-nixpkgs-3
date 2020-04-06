From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mediawiki: allow using default extensions
Date: Mon, 06 Apr 2020 10:57:58 +0000
Message-ID: <83436.c609724373@nixpkgs.nixlore.dev>
In-Reply-To: <83436@nixpkgs.nixlore.dev>
References: <83436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83436#issuecomment-609724373
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse can you please elaborate, or point to an example of such package? I'm struggling to imagine how this works and would like to write better modules too:)

Also, I'm wondering whether this PR should use `true` instead of `null` as that would result in slightly more self-descriptive configuration.
