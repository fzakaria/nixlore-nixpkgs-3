From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: 1.7.6 -> 1.8.0
Date: Wed, 24 Apr 2019 04:13:01 +0000
Message-ID: <60014.c486060541@nixpkgs.nixlore.dev>
In-Reply-To: <60014@nixpkgs.nixlore.dev>
References: <60014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60014#issuecomment-486060541
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ajs124 As far as I know, the path setting is simply ignored for everything but sqlite. Notice also that the tests for gitea in NixOS are run for mysql, postgresql and sqlite (and succeeded with this PR.)

This error looks fishy, though: `gitea[22208]: panic: default addr for network '/var/lib/gitea/data' unknown`
