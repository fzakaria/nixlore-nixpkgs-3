From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.deeplabcut: init at 2.1.6
Date: Thu, 19 Dec 2019 11:32:56 +0000
Message-ID: <61253.c567453135@nixpkgs.nixlore.dev>
In-Reply-To: <61253@nixpkgs.nixlore.dev>
References: <61253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61253#issuecomment-567453135
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CMCDragonkai I'm a neuroscience phd candidate, and have been experimenting with using DeepLabCut for analyzing mouse & zebrafish behavior. It's gotten really popular over the past year. The installation situation is [a huge mess](https://github.com/AlexEMG/DeepLabCut/issues?q=is%3Aissue+is%3Aclosed+label%3AInstallation) however, lots of build problems that would be completely solved by nix.

On the less exciting note of trying to package this, I looked at `/nix/store/ip33qg72z8g82ym5a9pcfgzjqzin3id8-python3.7-deeplabcut-2.1.3.drv` and saw only references to `opencv3`...anyone know how to find out how `opencv4` is getting included?
