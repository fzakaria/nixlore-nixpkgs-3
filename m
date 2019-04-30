From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Awesome 4.3: beautiful.gtk is not supported
Date: Tue, 30 Apr 2019 23:52:00 +0000
Message-ID: <60538.c488155430@nixpkgs.nixlore.dev>
In-Reply-To: <60538@nixpkgs.nixlore.dev>
References: <60538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60538#issuecomment-488155430
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should not be necessary to use `gtk3-x11`, `gtk3` should work just fine.

See https://github.com/NixOS/nixpkgs/pull/43150 for docs on `wrapGAppsHook`, which will populate the environment variable automatically.
