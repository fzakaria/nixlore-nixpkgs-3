From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: builtins.toPath is misbehaving
Date: Wed, 29 Apr 2015 15:25:53 +0000
Message-ID: <7624.c97469980@nixpkgs.nixlore.dev>
In-Reply-To: <7624@nixpkgs.nixlore.dev>
References: <7624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7624#issuecomment-97469980
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might work:

```
src = /. + "${repo_dir}/${repo}/${pkg_name}";
```
