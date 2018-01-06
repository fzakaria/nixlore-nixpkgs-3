From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib-networking: Fix glib-networking for macOS
Date: Sat, 06 Jan 2018 10:35:57 +0000
Message-ID: <33459.c355738378@nixpkgs.nixlore.dev>
In-Reply-To: <33459@nixpkgs.nixlore.dev>
References: <33459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33459#issuecomment-355738378
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you provide the full build log without any patch (especially the `MODULES TO BUILD:` section). It should not really ask for webkit when we use `-DWITH_WEBKIT3=OFF`.
