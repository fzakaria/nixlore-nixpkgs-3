From: "JenniferPadilla" <JenniferPadilla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: generate-config.pl does not work well with boot.kernelPatches.extraConfig
Date: Wed, 28 Apr 2021 01:13:37 +0000
Message-ID: <59914.c828066510@nixpkgs.nixlore.dev>
In-Reply-To: <59914@nixpkgs.nixlore.dev>
References: <59914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59914#issuecomment-828066510
X-GitHub-Login: JenniferPadilla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@snajpa I'm hitting the exact same repeated question while bisecting for a bug introduced between 5.7 and 5.8 that makes my VMs hang for minutes at a time. Is there anything I can define so `generate-config.pl` answers with, say, `m`, as, according to its comments, it's attempting to do anyway?
