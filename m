From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZSH getent
Date: Fri, 04 Nov 2016 00:16:24 +0000
Message-ID: <20138.c258312332@nixpkgs.nixlore.dev>
In-Reply-To: <20138@nixpkgs.nixlore.dev>
References: <20138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20138#issuecomment-258312332
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This could be rewritten as:

```
[[ -n ${commands[getent]} ]] || getent() {
```

So yes please provide a patch or report this to upstream.
