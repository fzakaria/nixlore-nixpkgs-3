From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.gnome-desktop: fix path substitution
Date: Sat, 17 Nov 2018 15:44:12 +0000
Message-ID: <50507.c439626343@nixpkgs.nixlore.dev>
In-Reply-To: <50507@nixpkgs.nixlore.dev>
References: <50507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50507#issuecomment-439626343
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder why `substituteAll` stopped substituting variables starting with uppercase letter.
