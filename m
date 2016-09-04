From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wiki: I3 Window Manager
Date: Sun, 04 Sep 2016 08:26:42 +0000
Message-ID: <13269.c244590320@nixpkgs.nixlore.dev>
In-Reply-To: <13269@nixpkgs.nixlore.dev>
References: <13269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13269#issuecomment-244590320
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@siddharthist 

For the record, the information on this wiki page is pretty much outdated:
- there is no need to have `dmenu` and `i3status` in environment.systemPackages since  89fa4724f188d2950203446e91720b3880c5d9c3.
- I am pretty sure `i3status` will not show any error and just work out of the box.

The place of choice to document modules is the [`meta.doc`](http://hydra.nixos.org/job/nixos/trunk-combined/nixos.manual.x86_64-linux/latest/download/2/nixos/index.html#sec-meta-attributes) module attribute.
