From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: 6.9.3-9 -> 6.9.5-2
Date: Sat, 16 Jul 2016 10:30:32 +0000
Message-ID: <16958.c233124129@nixpkgs.nixlore.dev>
In-Reply-To: <16958@nixpkgs.nixlore.dev>
References: <16958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16958#issuecomment-233124129
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 6->7 major update is likely to break some reverse dependencies, as there were many symbols removed http://abi-laboratory.pro/tracker/objects_report/imagemagick/6.9.5-2/7.0.1-0/report.html
