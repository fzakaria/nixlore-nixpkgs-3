From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Avahi issues with 16.09
Date: Wed, 01 Feb 2017 06:26:54 +0000
Message-ID: <19034.c276582798@nixpkgs.nixlore.dev>
In-Reply-To: <19034@nixpkgs.nixlore.dev>
References: <19034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19034#issuecomment-276582798
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this issue was fixed by https://github.com/NixOS/nixpkgs/pull/20871, as far as I can see. Although, this caused https://github.com/NixOS/nixpkgs/issues/22302 and finally https://github.com/NixOS/nixpkgs/issues/22322 which makes xfce4 unusable for me - do you see a way to fix this whole issue? It seems like having https://github.com/NixOS/nixpkgs/pull/20871 is a good thing.

Do you think a reboot would solve the problem for me with xfce?
