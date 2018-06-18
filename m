From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add package & NixOS module for journaldriver
Date: Mon, 18 Jun 2018 17:13:11 +0000
Message-ID: <42134.c398128054@nixpkgs.nixlore.dev>
In-Reply-To: <42134@nixpkgs.nixlore.dev>
References: <42134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42134#issuecomment-398128054
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refactored to use the `DynamicUser` feature in systemd instead of allocating a user explicitly.
