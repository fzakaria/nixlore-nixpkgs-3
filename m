From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME should probably add gtk to systemPackages, or else hicolor icons are missing
Date: Sun, 22 Jan 2017 15:46:24 +0000
Message-ID: <20874.c274338592@nixpkgs.nixlore.dev>
In-Reply-To: <20874@nixpkgs.nixlore.dev>
References: <20874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20874#issuecomment-274338592
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should more likely be an explicit `${gtk}/bin/gtk-update-icon-cache` or similar.
