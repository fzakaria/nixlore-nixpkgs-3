From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dtools: 2.075.1 -> 2.078.0
Date: Sun, 07 Jan 2018 09:29:39 +0000
Message-ID: <33543.c355810173@nixpkgs.nixlore.dev>
In-Reply-To: <33543@nixpkgs.nixlore.dev>
References: <33543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33543#issuecomment-355810173
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it reasonable to keep `rdmd_test` installed? (Is there any use case beyond our `checkPhase`?)

```console
$ /nix/store/z28shj7a8g2n4phsavkfis3rihlws80x-dtools-2.078.0/bin/rdmd_test
object.Exception@rdmd_test.d(63): Path to rdmd does not exist: rdmd.d
----------------
??:? pure @safe void std.exception.bailOut!(Exception).bailOut(immutable(char)[], ulong, const(char[])) [0x48fbde]
??:? pure @safe bool std.exception.enforce!(Exception, bool).enforce(bool, lazy const(char)[], immutable(char)[], ulong) [0x4943c8]
??:? _Dmain [0x489377]
```
