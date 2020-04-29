From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Migrate some go builds from buildGoPackage to buildGoModule
Date: Wed, 29 Apr 2020 23:45:33 +0000
Message-ID: <86282.r403114801@nixpkgs.nixlore.dev>
In-Reply-To: <86282@nixpkgs.nixlore.dev>
References: <86282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86282#pullrequestreview-403114801
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Let's keep using `buildGoPackage` in packages with vendorized dependencies (`vendor/` directory)
