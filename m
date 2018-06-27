From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Mark more unfree licenses as unfree.
Date: Wed, 27 Jun 2018 11:38:01 +0000
Message-ID: <42531.c400641678@nixpkgs.nixlore.dev>
In-Reply-To: <42531@nixpkgs.nixlore.dev>
References: <42531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42531#issuecomment-400641678
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could indeed have kept these licenses marked as "free" with a comment because they are non-free but redistributable, as for `redistributableFirmware`. However, I guess it would be much better to separate the two pieces of information indeed. What can be built on Hydra is a different question than what the user can install if they only want free software.
