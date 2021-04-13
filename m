From: "eeight" <eeight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox no WebGL on Intel hardware: FEATURE_FAILURE_GLXTEST_FAILED
Date: Tue, 13 Apr 2021 07:56:03 +0000
Message-ID: <81514.c818528807@nixpkgs.nixlore.dev>
In-Reply-To: <81514@nixpkgs.nixlore.dev>
References: <81514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81514#issuecomment-818528807
X-GitHub-Login: eeight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we get this reopened?
I recently started having the same exact problem using firefox-bin (also tried firefox without any luck)

When ran from the command line, firefox prints
```
[GFX1-]: glxtest: libpci missing
```
When `MOZ_ENABLE_WAYLAND=1`, output becomes
```
[GFX1-]: glxtest: libpci missing
[GFX1-]: glxtest: Could not connect to wayland socket
[GFX1-]: No GPUs detected via PCI
```

Which sounds relevant to the problem at hand.

What can I do to investigate further?
