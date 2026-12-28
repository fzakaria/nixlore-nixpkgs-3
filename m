From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flask-dramatiq: fix build
Date: Mon, 28 Dec 2026 20:50:37 +0000
Message-ID: <608548.c8163904351@nixpkgs.nixlore.dev>
In-Reply-To: <608548@nixpkgs.nixlore.dev>
References: <608548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608548#issuecomment-8163904351
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fittrackee fails to build because sqlalchemy 2.1.10 is incompatible with the version of geoalchemy that update (#585233) is blocked on rasterio (#606217). Since fittrackee is already broken let's go ahead with flask-dramatiq.
