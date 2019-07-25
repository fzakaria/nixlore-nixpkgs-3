From: "silverhook" <silverhook@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elisa: 0.3.0 -> 0.4.1
Date: Thu, 25 Jul 2019 06:56:53 +0000
Message-ID: <63889.c514922022@nixpkgs.nixlore.dev>
In-Reply-To: <63889@nixpkgs.nixlore.dev>
References: <63889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63889#issuecomment-514922022
X-GitHub-Login: silverhook
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```fish
➤ strace elisa 2> elisa-strace

fish: 'strace elisa 2> elisa-strace' terminated by signal SIGSEGV (Address boundary error)
```

[elisa-strace.txt](https://github.com/NixOS/nixpkgs/files/3430100/elisa-strace.txt)
