From: "JohannesRudolph" <JohannesRudolph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox-wayland cannot be started if it is already running
Date: Thu, 26 Aug 2021 11:28:17 +0000
Message-ID: <87895.c906322377@nixpkgs.nixlore.dev>
In-Reply-To: <87895@nixpkgs.nixlore.dev>
References: <87895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87895#issuecomment-906322377
X-GitHub-Login: JohannesRudolph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Coda-Coda thanks so much for your suggested fix, I can confirm this fixed it for me. 

Though this appears to use `pkgs.firefox` instead of `pkgs.firefox-wayland` as a base now? 

Anyhow, I think this issue should be reopened, something's wrong about the firefox-wayland package. I had firefox-wayland installed via configuration.nix and could still observe the original issue as reported by @evils
