From: "AdrianVovk" <AdrianVovk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DMD or related packages are broken on NixOS 18.09
Date: Tue, 15 May 2018 22:27:58 +0000
Message-ID: <40461.c389333553@nixpkgs.nixlore.dev>
In-Reply-To: <40461@nixpkgs.nixlore.dev>
References: <40461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40461#issuecomment-389333553
X-GitHub-Login: AdrianVovk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xeji Alright I see now. Aren't the stable channels fixed to a single version and just recieve maintenance/security updates? It'd be awesome if there was a rolling-esqe release model (like unstable) that actually checked all of the packages. Therefore there could be new versions for people that want it but not breaking changes that stop a nixos-rebuild.
