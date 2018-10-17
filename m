From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flyway: 5.1.4 -> 5.2.0
Date: Wed, 17 Oct 2018 10:38:42 +0000
Message-ID: <48523.c430578934@nixpkgs.nixlore.dev>
In-Reply-To: <48523@nixpkgs.nixlore.dev>
References: <48523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48523#issuecomment-430578934
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This needs to be fixed:

```console
$ flyway
Error: Could not find or load main class org.flywaydb.commandline.Main
```
