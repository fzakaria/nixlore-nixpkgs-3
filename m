From: "k0ral" <k0ral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termite: added a derivation to install the terminfo only.
Date: Wed, 04 Feb 2015 15:41:45 +0000
Message-ID: <6141.c72877207@nixpkgs.nixlore.dev>
In-Reply-To: <6141@nixpkgs.nixlore.dev>
References: <6141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6141#issuecomment-72877207
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I understand, this simply generates multiple entries in the store, from a single derivation.
Now, how would you elect which output to actually install, and fetch/install the adequate dependencies only ? I mean, without cluttering the derivation with a lot of `if`/`else`.
