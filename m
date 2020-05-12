From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgres: Do not log timestamp
Date: Tue, 12 May 2020 13:57:43 +0000
Message-ID: <87219.c627362796@nixpkgs.nixlore.dev>
In-Reply-To: <87219@nixpkgs.nixlore.dev>
References: <87219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87219#issuecomment-627362796
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This may break in fun ways if `extraConfig` contains `log_line_prefix`. Not sure if that warrants a release notes entry?
