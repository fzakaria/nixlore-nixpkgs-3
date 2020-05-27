From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: add service generation for swaylock
Date: Wed, 27 May 2020 13:43:03 +0000
Message-ID: <89019.c634669864@nixpkgs.nixlore.dev>
In-Reply-To: <89019@nixpkgs.nixlore.dev>
References: <89019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89019#issuecomment-634669864
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you using `swaylock` with a different compositor than Sway? In b9851a975e8255f8799aed3f4efaa399e19ea733 we moved that option to the Sway module (see also the comment in `pam.nix`), but for users that use a different compositor this isn't ideal (need to set the option manually - might be a good idea to at least mention this in `longDescription` of `swaylock`).
