From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Added an option to set default systemd.exec config
Date: Fri, 11 Nov 2016 09:29:37 +0000
Message-ID: <20335.c259917352@nixpkgs.nixlore.dev>
In-Reply-To: <20335@nixpkgs.nixlore.dev>
References: <20335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20335#issuecomment-259917352
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the use case for this? The example of setting `NoNewPrivileges` globally seems like it would break at least some services. In general, it seems hard to reason about the correctness of setting an option for all units.
