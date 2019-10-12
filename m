From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spring-boot: init at 2.1.9
Date: Sat, 12 Oct 2019 09:53:03 +0000
Message-ID: <70282.r300997521@nixpkgs.nixlore.dev>
In-Reply-To: <70282@nixpkgs.nixlore.dev>
References: <70282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70282#pullrequestreview-300997521
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nix-review pr 70282` [1](https://github.com/Mic92/nix-review)

  1 package were build:
- spring-boot
```shell
$ ./results/spring-boot/bin/spring shell
Spring Boot (v2.1.9.RELEASE)
Hit TAB to complete. Type 'help' and hit RETURN for help, and 'exit' to quit.

$ version
Spring CLI v2.1.9.RELEASE
$ encodepassword mysecret
{bcrypt}$2a$10$/SM56QEHnD3FTwoI18zv2eH.ZPrIHlrXtySof7iijwzQ.9vqO6acu
```

Reviewed-by: c0bw3b <c0bw3b@users.noreply.github.com>
