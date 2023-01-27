From: "Gaelan" <Gaelan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ant: missing dependency on JRE, needed at runtime
Date: Fri, 27 Jan 2023 10:22:02 +0000
Message-ID: <4105.c1406301757@nixpkgs.nixlore.dev>
In-Reply-To: <4105@nixpkgs.nixlore.dev>
References: <4105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4105#issuecomment-1406301757
X-GitHub-Login: Gaelan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still broken; ant just hangs forever unless you do (e.g.) `nix shell nixpkgs#ant nixpkgs#jdk`
