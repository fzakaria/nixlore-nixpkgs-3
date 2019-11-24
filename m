From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] [19.09] azure-cli: init at 2.0.76
Date: Sun, 24 Nov 2019 18:44:06 +0000
Message-ID: <74014.c557916054@nixpkgs.nixlore.dev>
In-Reply-To: <74014@nixpkgs.nixlore.dev>
References: <74014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74014#issuecomment-557916054
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to be the extension introspection tests that are failing on darwin for azure-cli-core. Note that upstream doesn't have a macos setup in their travis build matrix - it's possible these aren't regularly tested.
