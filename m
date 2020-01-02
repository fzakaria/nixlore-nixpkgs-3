From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apr: fix static musl build
Date: Thu, 02 Jan 2020 16:14:29 +0000
Message-ID: <76827.c570256183@nixpkgs.nixlore.dev>
In-Reply-To: <76827@nixpkgs.nixlore.dev>
References: <76827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76827#issuecomment-570256183
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, cross does not function yet but static build does.
```
tools/gen_test_char > include/private/apr_escape_test_char.h
/nix/store/xb062l4b76zyhq6grqf4iyfdikkpg8fl-bash-4.4-p23/bin/bash: tools/gen_test_char: cannot execute binary file: Exec format error
```
Could try again with http://svn.apache.org/viewvc?view=revision&revision=1871998
