From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Gnome-latex: init at 3.28.1
Date: Thu, 21 Jun 2018 12:47:40 +0000
Message-ID: <42325.c399091438@nixpkgs.nixlore.dev>
In-Reply-To: <42325@nixpkgs.nixlore.dev>
References: <42325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42325#issuecomment-399091438
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latter is caused by missing dconf service. You would need to add `dconf` to `environment.systemPackages`.
