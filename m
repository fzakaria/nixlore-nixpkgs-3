From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: disable auto updates using distribution policies.
Date: Wed, 03 Oct 2018 14:12:30 +0000
Message-ID: <47357.c426652647@nixpkgs.nixlore.dev>
In-Reply-To: <47357@nixpkgs.nixlore.dev>
References: <47357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47357#issuecomment-426652647
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

a side note: partitioning the install phase of the firefox build into a separate derivation would help iterate on this.
