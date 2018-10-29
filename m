From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add generated documentation for library functions
Date: Mon, 29 Oct 2018 11:13:21 +0000
Message-ID: <49275.c433872983@nixpkgs.nixlore.dev>
In-Reply-To: <49275@nixpkgs.nixlore.dev>
References: <49275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49275#issuecomment-433872983
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Working on making it an appendix. One maybe long-term project is to fix the code examples with absolute function names, so

```
mod 11 10
=> 1
mod 1 10
=> 1
```

becomes

```
lib.trivial.mod 11 10
=> 1
lib.trivial.mod 1 10
=> 1
```

this might be part of a larger effort to improve the examples, though, like adding titles and splitting shared examples in to two?

Also, what is the status of splitting the input with the output, for testable doc comments?
