From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packer: add missing go-dependency
Date: Tue, 08 Aug 2017 06:53:00 +0000
Message-ID: <27907.r54848182@nixpkgs.nixlore.dev>
In-Reply-To: <27907@nixpkgs.nixlore.dev>
References: <27907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27907#pullrequestreview-54848182
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the old repo was transferred from `github.com/mitchellh/packer` to `github.com/hashicorp/packer`. We should change package `src` and `goPackagePath` to the new one instead of adding it in `goDeps`.
