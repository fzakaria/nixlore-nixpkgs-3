From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grub + efi broken
Date: Thu, 23 Jun 2016 10:58:02 +0000
Message-ID: <16374.c228016099@nixpkgs.nixlore.dev>
In-Reply-To: <16374@nixpkgs.nixlore.dev>
References: <16374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16374#issuecomment-228016099
X-GitHub-Login: spinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@paspanag, I'm not very good with grub but device="nodev" looks suspicious to me. what does it do?
I'm using device="/dev/xxx" and works for me (I'm not sure that's the case here).
