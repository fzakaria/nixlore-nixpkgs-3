From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add miscellaneous OCaml Packages
Date: Sat, 27 Jun 2015 11:50:44 +0000
Message-ID: <8291.c116019895@nixpkgs.nixlore.dev>
In-Reply-To: <8291@nixpkgs.nixlore.dev>
References: <8291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8291#issuecomment-116019895
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know have the following error when fetching the source of `bitstring_git`:

```
fatal: missing blob object '41833a9ba6b4b3ded32d97c0a5a8934e003a44f4'
error: https://code.google.com/p/bitstring/ did not send all necessary objects

fatal: Server does not support shallow clients
fatal: The remote end hung up unexpectedly
Unable to checkout f1673f86fd358706beb7b5ce357eb4e0ff1d970a from https://code.google.com/p/bitstring/.
```

I don’t know what this means.
