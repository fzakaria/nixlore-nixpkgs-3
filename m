From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Plymouth splash screen
Date: Fri, 08 Jul 2016 17:55:41 +0000
Message-ID: <16763.c231428142@nixpkgs.nixlore.dev>
In-Reply-To: <16763@nixpkgs.nixlore.dev>
References: <16763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16763#issuecomment-231428142
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should wait till staging hits master with needed fixes for systemd till we can merge this.

I have also splitted early consolefonts to #16801 -- turns out they are not always needed and can even make it worse (if you don't add display driver module to initrd).
