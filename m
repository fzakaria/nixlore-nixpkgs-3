From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/acme: support "full.pem" (for lighttpd)
Date: Wed, 07 Jun 2017 20:54:53 +0000
Message-ID: <26459.r42731695@nixpkgs.nixlore.dev>
In-Reply-To: <26459@nixpkgs.nixlore.dev>
References: <26459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26459#pullrequestreview-42731695
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM but I just noticed that we're not checking if a plugin is enabled before chown/chmodding the pem files.

Reviewed-by: fpletz <fpletz@users.noreply.github.com>
