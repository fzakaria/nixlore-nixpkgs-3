From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/services/samba: install samba when nixos module is enabled
Date: Fri, 17 Jul 2020 18:16:11 +0000
Message-ID: <85464.c660265730@nixpkgs.nixlore.dev>
In-Reply-To: <85464@nixpkgs.nixlore.dev>
References: <85464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85464#issuecomment-660265730
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should probably use `config.services.samba.package` instead. Otherwise LGTM.
