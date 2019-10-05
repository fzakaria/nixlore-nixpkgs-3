From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] initrd-network service: stop networking before stage-2
Date: Sat, 05 Oct 2019 11:45:21 +0000
Message-ID: <62297.c538642764@nixpkgs.nixlore.dev>
In-Reply-To: <62297@nixpkgs.nixlore.dev>
References: <62297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62297#issuecomment-538642764
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A possible problem with that is that people might already have setups dependent on this. I'd say let's make that an option dependent on a user's state version by default. Also a release notes entry is needed.
