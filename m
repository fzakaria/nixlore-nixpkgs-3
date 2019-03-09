From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sublime3: fix icon
Date: Sat, 09 Mar 2019 18:02:40 +0000
Message-ID: <57130.c471206761@nixpkgs.nixlore.dev>
In-Reply-To: <57130@nixpkgs.nixlore.dev>
References: <57130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57130#issuecomment-471206761
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, `gtk.iconCache.enable = false;` fixes the Sublime Text icon but breaks most of others.
