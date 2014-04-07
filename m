From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst-plugins-bad: disable faac by default because it's unfree
Date: Mon, 07 Apr 2014 16:00:33 +0000
Message-ID: <2159.c39748732@nixpkgs.nixlore.dev>
In-Reply-To: <2159@nixpkgs.nixlore.dev>
References: <2159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2159#issuecomment-39748732
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gst-plugins-bad are supposed to be lower-quality plugins.
The ones with flaky licensing/patent issues is gst-plugins-ugly.
As far as I know, the license for gst-plugins-bad is LGPL2+ no matter what plugins you enable/disable. 

I think there is an issue that wants to create some `onlyFree` config setting for people who don't want any unfree/patented pkgs. There's no desire to enable that by default.
