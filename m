From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql-wal-receiver: add module
Date: Wed, 26 Jun 2019 04:59:19 +0000
Message-ID: <63799.c505718661@nixpkgs.nixlore.dev>
In-Reply-To: <63799@nixpkgs.nixlore.dev>
References: <63799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63799#issuecomment-505718661
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: I'm not sure whether the services defined in this module should use `DynamicUser` instead of creating a dedicated user. It is desirable for the generated backup files to have a stable owner after all.
