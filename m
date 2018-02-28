From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos: add the strongswan-swanctl service
Date: Wed, 28 Feb 2018 11:04:39 +0000
Message-ID: <27958.c369205482@nixpkgs.nixlore.dev>
In-Reply-To: <27958@nixpkgs.nixlore.dev>
References: <27958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27958#issuecomment-369205482
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've rebased this PR on the current `master`, I've updated the options to the just released StrongSwan-5.6.2, I fixed the `file` options and the test and I implemented my proposed compromise by dropping the 600+ strongswan options in favor of a literal configuration. Now we have a respectable 134 new options.
