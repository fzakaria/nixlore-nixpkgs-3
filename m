From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk3: re-enable demos
Date: Thu, 13 Jun 2019 18:04:42 +0000
Message-ID: <63060.c501817114@nixpkgs.nixlore.dev>
In-Reply-To: <63060@nixpkgs.nixlore.dev>
References: <63060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63060#issuecomment-501817114
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC the demos need to be wrapped to add GTK GSettings schemas to `XDG_DATA_DIRS`. And `wrapGAppsHook` will not work because it already depends on `gtk3`.
