From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive.combine: patch paths into texmf.cnf instead of environment variables
Date: Sun, 27 Mar 2016 20:07:35 +0000
Message-ID: <12768.c202137555@nixpkgs.nixlore.dev>
In-Reply-To: <12768@nixpkgs.nixlore.dev>
References: <12768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12768#issuecomment-202137555
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just noticed this changes an error message in one case, adding

```
mktexpk: Cannot find mktex.opt; check your installation.
```

but I have no case where it would actually introduce a new failure.
