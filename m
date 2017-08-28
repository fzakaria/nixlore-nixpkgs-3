From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clang++ wrapper does not add standard header
Date: Mon, 28 Aug 2017 12:52:09 +0000
Message-ID: <28604.c325344881@nixpkgs.nixlore.dev>
In-Reply-To: <28604@nixpkgs.nixlore.dev>
References: <28604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28604#issuecomment-325344881
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 I used `nix-shell` (also this should make a difference)

```
$ nix-shell -p clang --command 'clang++ foo.cpp'
```

Do you have problems to reproduce it?
