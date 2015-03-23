From: "svenkeidel" <svenkeidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ati_unfree: /etc/ati/amdpcsdb cannot be created or modified
Date: Mon, 23 Mar 2015 19:50:46 +0000
Message-ID: <6954.c85166675@nixpkgs.nixlore.dev>
In-Reply-To: <6954@nixpkgs.nixlore.dev>
References: <6954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6954#issuecomment-85166675
X-GitHub-Login: svenkeidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe symlinking individual files from `...ati-drivers/etc/ati/` to `/etc/ati/` instead of linking the directory. Is this possible somehow?
