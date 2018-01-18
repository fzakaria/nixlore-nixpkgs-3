From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gutenberg: init at 0.3.1
Date: Thu, 18 Jan 2018 15:40:17 +0000
Message-ID: <33975.r89825583@nixpkgs.nixlore.dev>
In-Reply-To: <33975@nixpkgs.nixlore.dev>
References: <33975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33975#pullrequestreview-89825583
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-linux
```
   Compiling nom v3.2.1
thread '<unnamed>' panicked at 'failed to acquire jobserver token: Resource temporarily unavailable (os error 11)', src/librustc_trans/back/write.rs:error: failed to acquire jobserver token: Resource temporarily unavailable (os error 11)

1619:28
error: failed to acquire jobserver token

Caused by:
  Resource temporarily unavailable (os error 11)
builder for ‘/nix/store/0a1ib48mf3mmjpxlwxpary332j4kp53q-gutenberg-0.2.2.drv’ failed with exit code 101
error: build of ‘/nix/store/0a1ib48mf3mmjpxlwxpary332j4kp53q-gutenberg-0.2.2.drv’ failed
```
