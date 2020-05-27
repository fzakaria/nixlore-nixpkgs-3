From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross-compiling gtk3.dev fails
Date: Wed, 27 May 2020 03:06:38 +0000
Message-ID: <80813.c634399959@nixpkgs.nixlore.dev>
In-Reply-To: <80813@nixpkgs.nixlore.dev>
References: <80813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80813#issuecomment-634399959
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#88222 does that, but that is just for the introspection data that is built the same time as gir-repository itself. We need to also rig up something elsewhere (via the setup hook?) for packages using meson.
