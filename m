From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vala_0_38, vala_0_40, vala_0_42: add configuration to disable graphviz (to reduce closure size)
Date: Fri, 28 Dec 2018 07:58:51 +0000
Message-ID: <53000.c450312250@nixpkgs.nixlore.dev>
In-Reply-To: <53000@nixpkgs.nixlore.dev>
References: <53000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53000#issuecomment-450312250
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If https://gitlab.gnome.org/GNOME/gitg/merge_requests/16#note_345578 is correct and gitg is the only program using valadoc, we should be able to disable it outright, since we do not build gitg docs.
