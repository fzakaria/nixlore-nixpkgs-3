From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium: speechSynthesis does not work
Date: Sun, 27 Oct 2024 08:29:09 +0000
Message-ID: <41074.c2439906352@nixpkgs.nixlore.dev>
In-Reply-To: <41074@nixpkgs.nixlore.dev>
References: <41074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41074#issuecomment-2439906352
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`speechd` is included in `chromium` as of https://github.com/NixOS/nixpkgs/pull/133544 (and switched to `speechd-minimal` in https://github.com/NixOS/nixpkgs/pull/329658). Can anyone reproduce this issue on Chromium?
