From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: Makes the -dev output reproducible
Date: Sat, 09 Mar 2019 01:05:15 +0000
Message-ID: <57100.c471129702@nixpkgs.nixlore.dev>
In-Reply-To: <57100@nixpkgs.nixlore.dev>
References: <57100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57100#issuecomment-471129702
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails with 4.20, I'm thinking they changed just enough not to be an issue.

```
rm: missing operand
Try 'rm --help' for more information.
```
