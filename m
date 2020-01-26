From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minecraft-server: 1.14.4 -> 1.15.2
Date: Sun, 26 Jan 2020 17:27:59 +0000
Message-ID: <78514.c578523892@nixpkgs.nixlore.dev>
In-Reply-To: <78514@nixpkgs.nixlore.dev>
References: <78514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78514#issuecomment-578523892
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The builder for fetchurl does some parsing and splitting. Perhaps the first word got dropped somehow. Might be worth investigating.
