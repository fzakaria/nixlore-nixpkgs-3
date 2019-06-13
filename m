From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk3: re-enable demos
Date: Thu, 13 Jun 2019 19:57:07 +0000
Message-ID: <63060.c501856061@nixpkgs.nixlore.dev>
In-Reply-To: <63060@nixpkgs.nixlore.dev>
References: <63060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63060#issuecomment-501856061
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, why does `wrapGAppsHook` even depend on GTK? GTK applications will already have it in their dependencies and non-GTK do not need it.
