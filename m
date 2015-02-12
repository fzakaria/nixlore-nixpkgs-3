From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing bluetooth firmware
Date: Thu, 12 Feb 2015 00:19:33 +0000
Message-ID: <5427.c73993935@nixpkgs.nixlore.dev>
In-Reply-To: <5427@nixpkgs.nixlore.dev>
References: <5427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5427#issuecomment-73993935
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

debians firmware for iwlwifi was seriously out of date and didn't have firmware supported for new kernels. This is all fixed now by using the kernel firmware-linux git repo.
