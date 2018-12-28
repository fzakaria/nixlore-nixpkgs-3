From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.09] wget: disable feature responsible for CVE-2018-20483
Date: Fri, 28 Dec 2018 08:40:29 +0000
Message-ID: <52979.c450318382@nixpkgs.nixlore.dev>
In-Reply-To: <52979@nixpkgs.nixlore.dev>
References: <52979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52979#issuecomment-450318382
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The actual fix disables the option by default anyway, but at runtime instead of build time (putting it being `wget --xattr`). But I don't mind backporting the patches, they should apply easily.
