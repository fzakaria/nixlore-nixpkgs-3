From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Configuration file formats for JSON, INI, YAML and TOML
Date: Fri, 14 Feb 2020 16:27:37 +0000
Message-ID: <75584.c586362969@nixpkgs.nixlore.dev>
In-Reply-To: <75584@nixpkgs.nixlore.dev>
References: <75584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75584#issuecomment-586362969
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

is this ready for merge?

The only thing I wish is `jq .`-ing files before saving them. But I guess this can be added in a separate PR as a generator `lib.formats.jsonPretty`.
