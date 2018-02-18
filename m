From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] watchexec: init at 1.8.6
Date: Sun, 18 Feb 2018 13:49:03 +0000
Message-ID: <35103.c366517429@nixpkgs.nixlore.dev>
In-Reply-To: <35103@nixpkgs.nixlore.dev>
References: <35103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35103#issuecomment-366517429
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
  = note: ld: framework not found CoreServices
          clang-5.0: error: linker command failed with exit code 1 (use -v to see invocation)
```

Emmm. How do I add those?

Like that, I think. =)

```
    ++ lib.optionals stdenv.isDarwin [ CoreServices ];
```
