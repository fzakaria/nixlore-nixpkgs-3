From: "lightbulbjim" <lightbulbjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome3.gnome-disk-utility unable to find sgdisk
Date: Thu, 06 Jun 2019 04:28:39 +0000
Message-ID: <62749.c499343715@nixpkgs.nixlore.dev>
In-Reply-To: <62749@nixpkgs.nixlore.dev>
References: <62749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62749#issuecomment-499343715
X-GitHub-Login: lightbulbjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe we could patch libblockdev
> 
>     * https://github.com/storaged-project/libblockdev/blob/5ce832affe811df8985127f9f1e471b55d21f7f4/src/plugins/part.c

Hey, nice find :). That does indeed fix it. PR incoming.
