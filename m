From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] llvm 3.9: Download and build Polly
Date: Tue, 06 Dec 2016 18:22:14 +0000
Message-ID: <20941.c265229303@nixpkgs.nixlore.dev>
In-Reply-To: <20941@nixpkgs.nixlore.dev>
References: <20941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20941#issuecomment-265229303
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's this message, too, from clang build:
```bash
WARNING: substitution variables should be valid bash names,
"ccLDFlags+" isn't and therefore was skipped; 
it might be caused by multi-line phases in variables - see #14907 for details.
```
