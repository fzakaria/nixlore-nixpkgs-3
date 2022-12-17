From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wantedBy not working when used from upstream systemd units
Date: Sat, 17 Dec 2022 19:44:42 +0000
Message-ID: <81138.c1356429188@nixpkgs.nixlore.dev>
In-Reply-To: <81138@nixpkgs.nixlore.dev>
References: <81138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81138#issuecomment-1356429188
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't we just run `systemctl enable --root=where/ever *` or something?
