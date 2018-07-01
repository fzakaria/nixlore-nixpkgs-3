From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libcurl wrong config flags when cross compiling
Date: Sun, 01 Jul 2018 17:46:13 +0000
Message-ID: <42778.c401621847@nixpkgs.nixlore.dev>
In-Reply-To: <42778@nixpkgs.nixlore.dev>
References: <42778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42778#issuecomment-401621847
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ha! Yes! Currently this happens:

```
configure: WARNING: you should use --build, --host, --target
configure: WARNING: invalid host type: /dev/urandom
```

Will submit a PR for this shortly, thanks!
