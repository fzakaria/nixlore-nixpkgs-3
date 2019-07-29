From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meson: set multiple output dirs in setup hook
Date: Mon, 29 Jul 2019 16:16:45 +0000
Message-ID: <36326.c516059092@nixpkgs.nixlore.dev>
In-Reply-To: <36326@nixpkgs.nixlore.dev>
References: <36326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36326#issuecomment-516059092
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most packages use `join_paths`, which works. We are fixing issues when they occur and advocating for changing Meson expectations on related issues but we will need to step up offensive.
