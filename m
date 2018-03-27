From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox configuration problem
Date: Tue, 27 Mar 2018 09:33:39 +0000
Message-ID: <37898.c376459761@nixpkgs.nixlore.dev>
In-Reply-To: <37898@nixpkgs.nixlore.dev>
References: <37898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37898#issuecomment-376459761
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to : https://medium.com/georg-fritzsche/data-preference-changes-in-firefox-58-2d5df9c428b5

> toolkit.telemetry.enabled: This preference is now locked to reflect prerelease or release builds (true and false respectively). 

If I run `nix run -f channel:nixos-18.03 firefox -c firefox` this preference is locked to true so this suggests that nixpkgs builds firefox as a prerelease version instead of a release version.
