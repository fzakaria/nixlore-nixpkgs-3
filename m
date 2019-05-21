From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: indent(1) is empty
Date: Tue, 21 May 2019 14:45:14 +0000
Message-ID: <61768.c494422646@nixpkgs.nixlore.dev>
In-Reply-To: <61768@nixpkgs.nixlore.dev>
References: <61768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61768#issuecomment-494422646
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks like upstream issue.

```
$ du -sh */man/indent.1
0	indent-2.2.10/man/indent.1
60K	indent-2.2.12/man/indent.1
48K	indent-2.2.9/man/indent.1
```
