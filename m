From: "adamse" <adamse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alsaLib: 1.1.9 -> 1.2.1.1
Date: Sun, 02 Feb 2020 08:50:30 +0000
Message-ID: <74102.c581112899@nixpkgs.nixlore.dev>
In-Reply-To: <74102@nixpkgs.nixlore.dev>
References: <74102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74102#issuecomment-581112899
X-GitHub-Login: adamse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Between 1.1.9 and 1.2.1 two parts of alsa-lib has been moved out: `alsa-topology-conf` and `alsa-ucm-conf`. Should those be added perhaps? (See [changelog][])

There is also a newer release 1.2.1.2 which we might as well upgrade to instead?

[changelog]: https://www.alsa-project.org/wiki/Changes_v1.1.9_v1.2.1
