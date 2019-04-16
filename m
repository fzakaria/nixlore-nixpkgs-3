From: "eamsden" <eamsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/digital-ocean-image: init
Date: Tue, 16 Apr 2019 13:00:34 +0000
Message-ID: <58464.c483649135@nixpkgs.nixlore.dev>
In-Reply-To: <58464@nixpkgs.nixlore.dev>
References: <58464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58464#issuecomment-483649135
X-GitHub-Login: eamsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arianvp I'm testing an image now and then I'll push, then I have to go to $DAYJOB. Some things I'd like to do before I take off the draft label.
- [x] Duplicate the support from Amazon/GCE images for putting a NixOS config in the user data.
- [x] MIME-decode the vendor data and run the RNG initialization script therein.
- [ ] Figure out why we get a complete GNOME install in the image (wallpapers, Pango/Cairo, kitchen sink, etc) and stop that.
