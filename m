From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bootchart: 0.9 -> 0.14.7; make pybootchartgui available
Date: Wed, 21 Oct 2015 16:24:24 +0000
Message-ID: <10497.c149951324@nixpkgs.nixlore.dev>
In-Reply-To: <10497@nixpkgs.nixlore.dev>
References: <10497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10497#issuecomment-149951324
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@davidak, Note that the new bootchart uses a C-based trace capture mechanism --
bootchartd and bootchart-collector.  It gets built, but it needs to be
integrated into NixOS proper for it to be useful.

Meanwhile, on the immediately-usable front, this new package only provides the bootchart visualizer
-- pybootchart.
