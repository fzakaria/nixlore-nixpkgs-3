From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firehol 3.1.5: any firehol command results in error message
Date: Sun, 18 Feb 2018 14:17:33 +0000
Message-ID: <35114.c366519253@nixpkgs.nixlore.dev>
In-Reply-To: <35114@nixpkgs.nixlore.dev>
References: <35114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35114#issuecomment-366519253
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After fixing this, `firehol start` fails with a different error message. I discovered another bug caused by an unquoted command path in the `firehol` bash script. Fixed that as well. Working on a PR.
