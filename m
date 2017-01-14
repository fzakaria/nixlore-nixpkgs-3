From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strongswan: enable charon-systemd
Date: Sat, 14 Jan 2017 10:03:56 +0000
Message-ID: <21872.c272614464@nixpkgs.nixlore.dev>
In-Reply-To: <21872@nixpkgs.nixlore.dev>
References: <21872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21872#issuecomment-272614464
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:)

Of course I could make the systemd support optional with a `enableSystemd` flag. But I propose we try this first and see in practice if more people find the systemd dependency problematic. We can always add it later on.
