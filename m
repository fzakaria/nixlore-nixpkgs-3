From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: propagatedNativeBuildInputs does not propagate
Date: Tue, 23 Jul 2019 20:45:42 +0000
Message-ID: <64992.c514376968@nixpkgs.nixlore.dev>
In-Reply-To: <64992@nixpkgs.nixlore.dev>
References: <64992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64992#issuecomment-514376968
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`propagatedBuildInputs` looks correct to me because `xfce4-dev-tools` is a `nativeBuildInput`. `propagatedBuildInputs .  nativeBuildInputs = nativeBuildInput` so to speak. My nativeBuildInput's run time is my build time.
