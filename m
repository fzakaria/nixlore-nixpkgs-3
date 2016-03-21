From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] Use fix and extend function for all-packages.nix
Date: Mon, 21 Mar 2016 15:47:27 +0000
Message-ID: <14000.c199348816@nixpkgs.nixlore.dev>
In-Reply-To: <14000@nixpkgs.nixlore.dev>
References: <14000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14000#issuecomment-199348816
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When comparing `time nix-env -f. -qaP > /dev/null` this branch is a tiny bit faster that the commit it's based over. Over multiple runs I get approximately:

Before:

```
real    0m2.094s
user    0m1.908s
sys 0m0.185s
```

After:

```
real    0m2.070s
user    0m1.915s
sys 0m0.153s
```
