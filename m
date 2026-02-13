From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plymouth does not show password prompt with encrypted root
Date: Fri, 13 Feb 2026 21:11:26 +0000
Message-ID: <26722.c3899492296@nixpkgs.nixlore.dev>
In-Reply-To: <26722@nixpkgs.nixlore.dev>
References: <26722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26722#issuecomment-3899492296
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The TPM2 has nothing to do with whether or not the password prompt goes through plymouth. That is solely determined by whether you enable `boot.initrd.systemd.enable`.

`boot.initrd.systemd.enable` is already set to true in my config.
Before enabling TPM2 unlock, I at least saw the Plymouth splash (after entering the password in TTY). Since enabling TPM2 (PCR7), Plymouth doesn’t show up at all.
