From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Don't fail if env-vars cannot be written to
Date: Wed, 04 Nov 2015 06:33:27 +0000
Message-ID: <10262.c153596607@nixpkgs.nixlore.dev>
In-Reply-To: <10262@nixpkgs.nixlore.dev>
References: <10262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10262#issuecomment-153596607
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverted the stdenv rebuild in master, as it belongs to staging instead. (Gosh, I tried the github revert button, and it does such ugly things.)
