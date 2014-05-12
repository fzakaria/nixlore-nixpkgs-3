From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uzbl: Add gsettings_desktop_schemas as build input. Closes #2332
Date: Mon, 12 May 2014 09:17:20 +0000
Message-ID: <2624.c42811081@nixpkgs.nixlore.dev>
In-Reply-To: <2624@nixpkgs.nixlore.dev>
References: <2624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2624#issuecomment-42811081
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, before you merge, I notice that copying URLs doesn't work: uzbl wants `xclip` as a run-time dependency. Do you want a separate issue for this?

To test: run `uzbl-browser`, press `yy`.
