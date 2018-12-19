From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: geoclue fails to start "Failed to load configuration file 'etc/geoclue/geoclue.conf'"
Date: Wed, 19 Dec 2018 18:19:47 +0000
Message-ID: <52512.c448694635@nixpkgs.nixlore.dev>
In-Reply-To: <52512@nixpkgs.nixlore.dev>
References: <52512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52512#issuecomment-448694635
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This suffers the same issue fwupd did: only the bundled config is used, not the one created by NixOS module.
