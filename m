From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flatpak SSL Certificate problem
Date: Thu, 23 Apr 2020 13:23:22 +0000
Message-ID: <82422.c618396749@nixpkgs.nixlore.dev>
In-Reply-To: <82422@nixpkgs.nixlore.dev>
References: <82422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82422#issuecomment-618396749
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running the steps to reproduce from https://github.com/p11-glue/p11-kit/issues/275#issue-556837079 and stracing the pkcs11 helper using `strace -f -p $(pgrep -f pkcs11-flatpak)` might be cleaner.
