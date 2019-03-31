From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] khal: 0.9.10 -> 0.10.0
Date: Sun, 31 Mar 2019 16:38:22 +0000
Message-ID: <58324.c478357256@nixpkgs.nixlore.dev>
In-Reply-To: <58324@nixpkgs.nixlore.dev>
References: <58324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58324#issuecomment-478357256
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream already fixed the issue with `type = discover` calendars in the [0.10.1 release](https://github.com/pimutils/khal/releases/tag/v0.10.1) yesterday.

@dtzWill Could you update the version to 0.10.1 and disable the tests again (maybe only for aarch64?)?
