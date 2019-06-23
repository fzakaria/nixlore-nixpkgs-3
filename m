From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add python packages
Date: Sun, 23 Jun 2019 17:12:23 +0000
Message-ID: <63692.c504770231@nixpkgs.nixlore.dev>
In-Reply-To: <63692@nixpkgs.nixlore.dev>
References: <63692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63692#issuecomment-504770231
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If I remove argparse, entrypoint2 won't build anymore:

The package (`setup.py`) should not declare a dependency on `argparse`, and should thus be fixed, preferably upstream.
