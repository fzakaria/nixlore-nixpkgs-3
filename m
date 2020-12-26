From: "kini" <kini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quassel: Start after its databases
Date: Sat, 26 Dec 2020 02:44:24 +0000
Message-ID: <9805.c751311462@nixpkgs.nixlore.dev>
In-Reply-To: <9805@nixpkgs.nixlore.dev>
References: <9805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9805#issuecomment-751311462
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mathnerd314 Out of curiosity, how are you using the NixOS module such that this became a problem for you? As far as I can see, the NixOS module doesn't even support non-sqlite backends, so I don't see what problem is solved by making it wait for PostgreSQL / MySQL to launch. For that matter, I don't think quassel upstream even has a MySQL backend at all. (I ask because I'm hoping to edit the module to allow switching to the PostgreSQL backend.)
