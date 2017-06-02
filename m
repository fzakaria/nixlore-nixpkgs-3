From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: Added extraEmulators option to chroot env.
Date: Fri, 02 Jun 2017 15:16:56 +0000
Message-ID: <26190.c305818013@nixpkgs.nixlore.dev>
In-Reply-To: <26190@nixpkgs.nixlore.dev>
References: <26190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26190#issuecomment-305818013
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh Ah, got it! I think we can either make two arguments (`extraPkgs` + `extraMultiPkgs`) or leave one and add them to `targetPkgs` (with a comment then).
