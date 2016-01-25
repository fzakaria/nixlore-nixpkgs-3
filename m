From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Postfix broken in https://nixos.org/channels/nixos-unstable
Date: Mon, 25 Jan 2016 09:09:32 +0000
Message-ID: <12605.c174443328@nixpkgs.nixlore.dev>
In-Reply-To: <12605@nixpkgs.nixlore.dev>
References: <12605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12605#issuecomment-174443328
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps this entry from the unstable release notes:

> Data directory for Postfix MTA server is moved from /var/postfix to /var/lib/postfix. Old configurations are migrated automatically. service.postfix module has also received many improvements, such as correct directories' access rights, new aliasFiles and mapFiles options and more.
