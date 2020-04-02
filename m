From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mariadb: update build configuration.
Date: Thu, 02 Apr 2020 09:07:54 +0000
Message-ID: <84087.c607720323@nixpkgs.nixlore.dev>
In-Reply-To: <84087@nixpkgs.nixlore.dev>
References: <84087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84087#issuecomment-607720323
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm personally fine backporting this to 20.03 - both TokuDB and RocksDB are enabled, and having this in 20.03 (and in the release notes) gives users some time to migrate.
