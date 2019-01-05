From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Geany: Support for GTK2 and GTK3
Date: Sat, 05 Jan 2019 16:13:08 +0000
Message-ID: <53409.c451667970@nixpkgs.nixlore.dev>
In-Reply-To: <53409@nixpkgs.nixlore.dev>
References: <53409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53409#issuecomment-451667970
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR doesn't add support for anything, it just renames parameters and changes code formatting. It seems like you can already do everything you want in current nixpkgs: `geany.override { gtk2 = gtk3; }`
