From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] skypeforlinux: 8.28.0.41 -> 8.32.0.44
Date: Sun, 14 Oct 2018 15:23:31 +0000
Message-ID: <48391.r164502740@nixpkgs.nixlore.dev>
In-Reply-To: <48391@nixpkgs.nixlore.dev>
References: <48391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48391#pullrequestreview-164502740
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

You'll need to update the sha256 in the application of `fetchurl`. This change will not work as-is. The correct sha256 is 0yzh4bmv8mrfp0ml9nhcpcy0lhi8jp1fnmnxy0krvnphkp8750c7.
