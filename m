From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin: wxmac: add needed inputs
Date: Wed, 28 Oct 2015 20:09:12 +0000
Message-ID: <10677.c151975642@nixpkgs.nixlore.dev>
In-Reply-To: <10677@nixpkgs.nixlore.dev>
References: <10677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10677#issuecomment-151975642
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat New (pure) darwin stdenv was made default a couple of weeks ago, and requires changes to many darwin builds. (And the whole Darwin world would have been broken anyways because of some issues with Nix and the latest XCode.) @pikajude has been leading the new stdenv development lately and knows the details.
