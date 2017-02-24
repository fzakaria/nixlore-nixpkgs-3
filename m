From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix service: try to downgrade schema
Date: Fri, 24 Feb 2017 10:48:42 +0000
Message-ID: <23117.c282262409@nixpkgs.nixlore.dev>
In-Reply-To: <23117@nixpkgs.nixlore.dev>
References: <23117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23117#issuecomment-282262409
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra The script would fall back gracefully if `--load-db` fails. Anyway: forward compatibility in Nix sounds much better!
