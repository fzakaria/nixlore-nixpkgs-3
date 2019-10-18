From: "NilsIrl" <NilsIrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spotifyd service doesn't work
Date: Fri, 18 Oct 2019 22:51:12 +0000
Message-ID: <71362.c543991566@nixpkgs.nixlore.dev>
In-Reply-To: <71362@nixpkgs.nixlore.dev>
References: <71362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71362#issuecomment-543991566
X-GitHub-Login: NilsIrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> by using `paplay` to play something as the `spotifyd` user

```
$ sudo -u spotifyd paplay imagine.wav
Home directory not accessible: Permission denied
Connection failure: Connection refused
pa_context_connect() failed: Connection refused
```

this seems to be the problem
