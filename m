From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cantarell-fonts build broken (GNOME 3 dependency)
Date: Tue, 20 Nov 2018 22:49:03 +0000
Message-ID: <50855.c440457080@nixpkgs.nixlore.dev>
In-Reply-To: <50855@nixpkgs.nixlore.dev>
References: <50855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50855#issuecomment-440457080
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, looks like the plain variant is only added if `buildInputs` is defined (adding eg. glib to `buildInputs` fixes the build).
