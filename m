From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] certbot: 0.6.0 -> 0.9.3
Date: Thu, 15 Dec 2016 16:06:18 +0000
Message-ID: <21174.r13159509@nixpkgs.nixlore.dev>
In-Reply-To: <21174@nixpkgs.nixlore.dev>
References: <21174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21174#pullrequestreview-13159509
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This breaks simp_le, see https://travis-ci.org/NixOS/nixpkgs/jobs/184230379#L3181.

Could you test simp_le with the new certbot/acme version? You would need to patch the `requirements.txt` to allow certbot 0.9.x.
