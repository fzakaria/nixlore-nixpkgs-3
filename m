From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] virtualbox-guestadditions: fix xorg incompatibility
Date: Sun, 23 Jun 2013 12:26:38 +0000
Message-ID: <671.c19873156@nixpkgs.nixlore.dev>
In-Reply-To: <671@nixpkgs.nixlore.dev>
References: <671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/671#issuecomment-19873156
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iElectric: vcunat made a patch (included in this pull) that uses the xorg version number to select the guest additions version to use. That should make it future proof.
