From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: reenable Hydra build
Date: Mon, 11 May 2020 09:10:54 +0000
Message-ID: <87580.r408995238@nixpkgs.nixlore.dev>
In-Reply-To: <87580@nixpkgs.nixlore.dev>
References: <87580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87580#pullrequestreview-408995238
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Borg shows the "newly built" paths: https://gist.github.com/GrahamcOfBorg/e07d085d4e7c4bde56d06d1d43e9f231  

It's just a single derivation per platform (checked locally), and surely used as dependency in others that get built.

Reviewed-by: vcunat <vcunat@users.noreply.github.com>
