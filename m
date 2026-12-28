From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb_123: init at 12.3.4
Date: Mon, 28 Dec 2026 10:03:00 +0000
Message-ID: <534850.c8146630125@nixpkgs.nixlore.dev>
In-Reply-To: <534850@nixpkgs.nixlore.dev>
References: <534850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534850#issuecomment-8146630125
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You might want to consider a 26.11 backport, I guess.  (right now it wouldn't build; I see an error with missing `pam_mariadb_mtr.so`)
