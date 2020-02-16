From: "mrkkrp" <mrkkrp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add nix-store-gcs-proxy service
Date: Sun, 16 Feb 2020 14:13:14 +0000
Message-ID: <79925.c586712066@nixpkgs.nixlore.dev>
In-Reply-To: <79925@nixpkgs.nixlore.dev>
References: <79925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79925#issuecomment-586712066
X-GitHub-Login: mrkkrp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andir Apparently you can't really run it without real credentials. If you have credentials you can provide them in one of the ways described here:

https://cloud.google.com/docs/authentication/production

This is why I had to abandon writing "real" tests.
