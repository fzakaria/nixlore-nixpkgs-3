From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-containers: add TimeoutStartSec option
Date: Wed, 31 Jul 2019 14:38:53 +0000
Message-ID: <65661.c516878077@nixpkgs.nixlore.dev>
In-Reply-To: <65661@nixpkgs.nixlore.dev>
References: <65661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65661#issuecomment-516878077
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To test this, i created an Installer live image with 100 containers configured and bootet it.

All containers start now. The start fails without this fix.
