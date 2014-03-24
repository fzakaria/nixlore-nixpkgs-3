From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xf86-video-ati: Update to 7.3.0.
Date: Mon, 24 Mar 2014 18:15:00 +0000
Message-ID: <1969.c38480314@nixpkgs.nixlore.dev>
In-Reply-To: <1969@nixpkgs.nixlore.dev>
References: <1969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1969#issuecomment-38480314
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it's all in x-updates as of a245aea (official repo). I'll just look at the recent build failure, find someone with amd/ati to test mesa-10.0.\* drivers, and then I can merge it (I tested nouveau, @iElectric tested intel).
