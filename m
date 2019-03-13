From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: setup hook of gobject-introspection in nativeBuildInputs does not run with strictDeps
Date: Wed, 13 Mar 2019 13:56:27 +0000
Message-ID: <56943.c472431924@nixpkgs.nixlore.dev>
In-Reply-To: <56943@nixpkgs.nixlore.dev>
References: <56943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56943#issuecomment-472431924
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For that second issue, I don't remember setup hooks being automatically propagated ever, but a setup can propagate a dependency that it will itself pick up.
