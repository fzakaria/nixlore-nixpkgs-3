From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Updated the SHA256 of the synergy package
Date: Fri, 05 Sep 2014 09:52:03 +0000
Message-ID: <3968.c54605498@nixpkgs.nixlore.dev>
In-Reply-To: <3968@nixpkgs.nixlore.dev>
References: <3968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3968#issuecomment-54605498
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hashes are actually the same, just in base-16 vs 32:

```
$ nix-hash --type sha256 --to-base16 19q8ck15f0jgpbzlm34dzp046wf3iiwa21s1qfyj5sj7xjxwa367
c70cc5bbec47ea22bdc34107a1788cc37143c0fd8d8c4affba4f0257c26408a7
```
