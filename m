From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snapTools.makeSnap: init
Date: Tue, 25 Jun 2019 15:04:58 +0000
Message-ID: <63457.c505486586@nixpkgs.nixlore.dev>
In-Reply-To: <63457@nixpkgs.nixlore.dev>
References: <63457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63457#issuecomment-505486586
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be interesting to walk the store paths and verify there are no symlinks to `/run`, and also that the `command`s are executable files.
