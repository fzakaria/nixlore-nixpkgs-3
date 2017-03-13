From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos unstable will not build firefox or firefox-esr
Date: Mon, 13 Mar 2017 15:02:29 +0000
Message-ID: <23720.c286134033@nixpkgs.nixlore.dev>
In-Reply-To: <23720@nixpkgs.nixlore.dev>
References: <23720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23720#issuecomment-286134033
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The firefox tests now reliably [segfault](http://hydra.nixos.org/build/50004395), on both x86 platforms, so the channel would not update.  I haven't heard of real-life problems with the updated firefox, though.
