From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnutar: unpacks from remote if filename contains colon / --force-local should be default
Date: Mon, 30 Jul 2018 18:13:11 +0000
Message-ID: <44213.c408958996@nixpkgs.nixlore.dev>
In-Reply-To: <44213@nixpkgs.nixlore.dev>
References: <44213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44213#issuecomment-408958996
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Swapping the flag makes a  lot of sense. But then I don't really like the idea of  a nixpkgs-specific patch altering a crucial tool's behavior in a non-standard way. Any chance we can get upstream to fix this?
