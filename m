From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sign bootloader to make it compatible with UEFI secure boot?
Date: Thu, 20 Aug 2020 10:25:35 +0000
Message-ID: <42127.c677513625@nixpkgs.nixlore.dev>
In-Reply-To: <42127@nixpkgs.nixlore.dev>
References: <42127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42127#issuecomment-677513625
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you guys considered using machine owner keys(MOKs) over signed bootloaders as MOKs are linked to one system. This would allow secure boot to be enabled.

for my original use-case, I was interested in booting NixOS on a machine at work I did not have keys for.
that said I cannot speak to the use-cases of others, so curious to see what others might think.
that said a general solution would seem nice tho.
