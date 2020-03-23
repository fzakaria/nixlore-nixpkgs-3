From: "stites" <stites@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pytorch: 1.2.0 -> 1.4.1, python3Packages.ignite: 0.2.1 -> 0.3.0
Date: Mon, 23 Mar 2020 22:03:23 +0000
Message-ID: <75827.c602880666@nixpkgs.nixlore.dev>
In-Reply-To: <75827@nixpkgs.nixlore.dev>
References: <75827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75827#issuecomment-602880666
X-GitHub-Login: stites
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> pytorch has a new tag for v1.4.1 -- please check if that works for you.

This branch has already scope-creeped from 1.3.0 and have had limited time to work on this. 1.4.1 should be considered an easy bump for the next person.

@sveitser I will check on this later, fbgemm looks like an old bug. Can you please provide a derivation?
