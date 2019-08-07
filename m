From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden: init at 1.15.2
Date: Wed, 07 Aug 2019 13:37:39 +0000
Message-ID: <65764.c519100586@nixpkgs.nixlore.dev>
In-Reply-To: <65764@nixpkgs.nixlore.dev>
References: <65764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65764#issuecomment-519100586
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

eval failure is because `gdk_pixbuf` was renamed to `gdk-pixbuf`.
