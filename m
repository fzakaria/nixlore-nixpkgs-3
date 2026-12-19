From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virt-manager: fix Wayland app_id by setting sys.argv[0]
Date: Sat, 19 Dec 2026 21:37:38 +0000
Message-ID: <604805.r6426488261@nixpkgs.nixlore.dev>
In-Reply-To: <604805@nixpkgs.nixlore.dev>
References: <604805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604805#pullrequestreview-6426488261
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219213738.o8bok5U77aRIjCZWAU1e-bmL__cqysS0-543eQ1UK5Y@z>

Changes requested.

Additionally: Please change your title. It's misleading. You're suggesting, you're doing something with `app_id` but, what you're really doing is fixing the `virt-manager` package. It should be something like:

virt-manager: fixed imports
