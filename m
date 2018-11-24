From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sarasa-gothic: rewrite: TTC and fixed-output
Date: Sat, 24 Nov 2018 13:27:09 +0000
Message-ID: <50974.c441367909@nixpkgs.nixlore.dev>
In-Reply-To: <50974@nixpkgs.nixlore.dev>
References: <50974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50974#issuecomment-441367909
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello and thanks for the contribution. Reducing closure size by a factor 10 and making it fixed-output is certainly welcomed.

To me removing `hydraPlatforms = [];` is fine. Other fonts don't use it.

Note: it seems a v0.7 has been released 2 days ago. Your PR could also update the font at the same time.
