From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell does not respect shell variables like NIX_PATH
Date: Fri, 17 Apr 2020 01:05:53 +0000
Message-ID: <85037.c614977304@nixpkgs.nixlore.dev>
In-Reply-To: <85037@nixpkgs.nixlore.dev>
References: <85037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85037#issuecomment-614977304
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes, this is an issue with double quotes. Replace with single quotes and bug disappears.
