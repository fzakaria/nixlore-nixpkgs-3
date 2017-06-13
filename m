From: "katyo" <katyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to run arm-none-eabi-gdb-py executable
Date: Tue, 13 Jun 2017 07:11:43 +0000
Message-ID: <26545.c308027875@nixpkgs.nixlore.dev>
In-Reply-To: <26545@nixpkgs.nixlore.dev>
References: <26545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26545#issuecomment-308027875
X-GitHub-Login: katyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue related to `gcc-arm-embedded` package.

I suppose, we need simply add dependency on python here, like this: https://github.com/NixOS/nixpkgs/commit/52243083ca96a33e5b1ebd3fa5d2f12f3991be2e
