From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onboard: 1.4.1
Date: Wed, 06 Dec 2017 23:39:02 +0000
Message-ID: <24986.c349811809@nixpkgs.nixlore.dev>
In-Reply-To: <24986@nixpkgs.nixlore.dev>
References: <24986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24986#issuecomment-349811809
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, it should be possible to make the dconf tests work with `dbus-run-session` see

https://github.com/NixOS/nixpkgs/blob/9adbe6476107c16fb5d70430560e57a344613ae4/pkgs/applications/office/paperwork/default.nix#L58-L59
