From: "pjstadig" <pjstadig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No archive context menu after installing thunar-archive-plugin
Date: Sun, 23 Jul 2023 12:09:16 +0000
Message-ID: <66735.c1646824007@nixpkgs.nixlore.dev>
In-Reply-To: <66735@nixpkgs.nixlore.dev>
References: <66735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66735#issuecomment-1646824007
X-GitHub-Login: pjstadig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be fixed now with the `programs.thunar.plugins` option. I was able to add the archive plugin and get a context menu.
