From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gtk doesn't export symbol that is listed in GIR file
Date: Sun, 03 Mar 2019 20:02:52 +0000
Message-ID: <55692.c469058386@nixpkgs.nixlore.dev>
In-Reply-To: <55692@nixpkgs.nixlore.dev>
References: <55692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55692#issuecomment-469058386
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, it looks like https://gitlab.gnome.org/GNOME/gtk/commit/a52431d2b42f3b458a3a2142f6f3e2c4501c1ccc was not backported: https://gitlab.gnome.org/GNOME/gtk/blob/3.24.5/gtk/a11y/gtkcellaccessibleparent.h#L131-135
