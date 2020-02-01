From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencc: fix broken build (=> fixes goldendict)
Date: Sat, 01 Feb 2020 15:28:01 +0000
Message-ID: <79009.c581040425@nixpkgs.nixlore.dev>
In-Reply-To: <79009@nixpkgs.nixlore.dev>
References: <79009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79009#issuecomment-581040425
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! simply override `LD_LIBRARAY_PATH` completely should be fine.
