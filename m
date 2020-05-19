From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make Meson aware of include directories and library paths
Date: Tue, 19 May 2020 00:34:27 +0000
Message-ID: <86159.c630506144@nixpkgs.nixlore.dev>
In-Reply-To: <86159@nixpkgs.nixlore.dev>
References: <86159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86159#issuecomment-630506144
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah yes that makes sense. I previously thought of trying to get Nixpkgs to provide pkg-config files packages that do not, so we don't need to rely on the wrapper scripts as much, but this is far far far less work and achieves much of the same benefit of the distro telling the build tool high level information rather than smuggling primitive information with wrappers.
