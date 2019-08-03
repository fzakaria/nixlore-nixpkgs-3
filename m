From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update php packages
Date: Sat, 03 Aug 2019 21:58:47 +0000
Message-ID: <65846.r270474067@nixpkgs.nixlore.dev>
In-Reply-To: <65846@nixpkgs.nixlore.dev>
References: <65846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65846#pullrequestreview-270474067
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I've have ran through the whole nix-review. Everything did build on my system, except for the oci8 packages. But those failed due to missing source archives. And I'm not willing to get those because it requires an oracle account.

Reviewed-by: etu <etu@users.noreply.github.com>
