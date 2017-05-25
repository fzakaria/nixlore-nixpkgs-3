From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solc: 0.4.8 -> 0.4.11
Date: Thu, 25 May 2017 15:38:36 +0000
Message-ID: <25923.c304042595@nixpkgs.nixlore.dev>
In-Reply-To: <25923@nixpkgs.nixlore.dev>
References: <25923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25923#issuecomment-304042595
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The expression fails to list platforms, so hydra only builds it for `x86_64-linux` to begin with.
