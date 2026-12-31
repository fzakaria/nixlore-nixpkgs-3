From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lz4: 1.11.1 -> 1.12.0
Date: Thu, 31 Dec 2026 18:10:32 +0000
Message-ID: <609735.c8261875704@nixpkgs.nixlore.dev>
In-Reply-To: <609735@nixpkgs.nixlore.dev>
References: <609735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609735#issuecomment-8261875704
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231181032.Djo6SjWiJ7HxUylrhRvSDfqYzF_7lUUaU4p83G_qt64@z>

do we want to backport to 26.11? according to the changelog, there are some security advisories that were fixed in this release. i'll add the label, but won't merge immediately or anything in case you have thoughts.

EDIT: ah, we'd need the previous update. well, if you agree, then i can help get a backport merged.
