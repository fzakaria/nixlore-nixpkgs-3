From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/setup.sh: undo `local -n` change
Date: Mon, 24 Jul 2017 17:25:06 +0000
Message-ID: <27618.r51839116@nixpkgs.nixlore.dev>
In-Reply-To: <27618@nixpkgs.nixlore.dev>
References: <27618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27618#pullrequestreview-51839116
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good. I may yet be tempted to do my aweful
```bash
bar="foo[@]"
baz=${!bar}
```
hack. But I'll do it on staging :).

Reviewed-by: Ericson2314 <Ericson2314@users.noreply.github.com>
