From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.consul: init
Date: Thu, 28 Nov 2019 22:50:24 +0000
Message-ID: <74006.c559615025@nixpkgs.nixlore.dev>
In-Reply-To: <74006@nixpkgs.nixlore.dev>
References: <74006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74006#issuecomment-559615025
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume attempt_id is a UUID, and key owner/repo.prnumber, but I don't think it's more documented than that: https://github.com/NixOS/ofborg/blob/da348bdacce16cdd84f15b46e0b57deb1731a3c0/ofborg/src/tasks/githubcommentposter.rs#L179
