From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-manual runs as root
Date: Mon, 23 Mar 2020 07:28:01 +0000
Message-ID: <83157.c602429060@nixpkgs.nixlore.dev>
In-Reply-To: <83157@nixpkgs.nixlore.dev>
References: <83157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83157#issuecomment-602429060
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I expect the best way will be to switch it to an unprivileged user.  (Regardless of being on installation image or not.)
