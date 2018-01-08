From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DNSCrypt project is closed.
Date: Mon, 08 Jan 2018 20:22:29 +0000
Message-ID: <33540.c356084715@nixpkgs.nixlore.dev>
In-Reply-To: <33540@nixpkgs.nixlore.dev>
References: <33540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33540#issuecomment-356084715
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch I added `autoreconfHook` and the head commit builds but the test (nixos/dnscrypt-proxy.nix) is failing with
```
error while loading shared libraries: libltdl.so.7:
```

Do you know the commit of the latest release?
