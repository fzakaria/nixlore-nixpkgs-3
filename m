From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wordpress: no option to add languages
Date: Fri, 13 Dec 2019 12:02:17 +0000
Message-ID: <75598.c565417282@nixpkgs.nixlore.dev>
In-Reply-To: <75598@nixpkgs.nixlore.dev>
References: <75598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75598#issuecomment-565417282
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the language does not exist in the folder, it cannot be selected. Nixos seems to only offer en_us by default. Since the wordpress installation is read-only you cannot install languages, plugins, themes or updates via the normal way with ftp.
