From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresql: fix nixos tests and add xml support
Date: Wed, 19 Jul 2017 21:21:00 +0000
Message-ID: <27405.c316521175@nixpkgs.nixlore.dev>
In-Reply-To: <27405@nixpkgs.nixlore.dev>
References: <27405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27405#issuecomment-316521175
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have updated the test now. `psql -U postgres` would require editing `pg_hba.conf`, but sudo works.
