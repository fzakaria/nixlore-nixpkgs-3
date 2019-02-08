From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-selinux-policy: init at 1.0
Date: Fri, 08 Feb 2019 16:59:59 +0000
Message-ID: <46612.c461871709@nixpkgs.nixlore.dev>
In-Reply-To: <46612@nixpkgs.nixlore.dev>
References: <46612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46612#issuecomment-461871709
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO the main criterion to decide whether to upstream the file is whether it can be reused by other distributions like desktop files, manual pages or appstream metadata can. Not sure if SELinux policies fall into this category.
