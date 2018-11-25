From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firefox{,bin}: 62.0.3 -> 63.0 & nss: 3.38-> 3.39
Date: Sun, 25 Nov 2018 15:57:25 +0000
Message-ID: <48862.c441450843@nixpkgs.nixlore.dev>
In-Reply-To: <48862@nixpkgs.nixlore.dev>
References: <48862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48862#issuecomment-441450843
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`LimitNOFILE`: observed default for `ulimit -n` is 1024 (and 4096 for `-Hn`).
