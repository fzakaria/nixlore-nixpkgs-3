From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.elasticsearch-curator: fix on staging
Date: Thu, 07 Jun 2018 02:35:08 +0000
Message-ID: <41603.c395273621@nixpkgs.nixlore.dev>
In-Reply-To: <41603@nixpkgs.nixlore.dev>
References: <41603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41603#issuecomment-395273621
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As for `certifi`, the only change was https://github.com/certifi/python-certifi/commit/bf1224e31f12c9bde8d83ac5c8d2c2360ad5640b (removed Elektronik Sertifika Hizmet from trusted). I'm suprised it causes so much rebuilds, according to ofborg, but I assume most of those are Python-only?
