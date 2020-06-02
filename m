From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixosTests.mysqlReplication is broken
Date: Tue, 02 Jun 2020 22:07:38 +0000
Message-ID: <61523.c637831606@nixpkgs.nixlore.dev>
In-Reply-To: <61523@nixpkgs.nixlore.dev>
References: <61523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61523#issuecomment-637831606
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was fixed by https://github.com/NixOS/nixpkgs/pull/61671, but the PR didn't mention it'd fix this issue, and we forgot to close this issue,
