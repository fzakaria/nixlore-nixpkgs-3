From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webbrowser: init at 29.0.0rc1
Date: Thu, 28 May 2020 15:47:34 +0000
Message-ID: <88012.r420223216@nixpkgs.nixlore.dev>
In-Reply-To: <88012@nixpkgs.nixlore.dev>
References: <88012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88012#pullrequestreview-420223216
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hey! Please review [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md) and squash and change commit messages accordingly.

All those `sed`s in the `configurePhase` don't sit well with me :thinking:. At a glance, neither `firefox` nor `palemoon` need them.

@AndersonTorres and @OPNA2608, you maintain `palemoon`, which this package is based on. Could you take a look?
