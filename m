From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: Add optional SQLite & Spatialite support
Date: Sun, 30 Apr 2017 13:31:01 +0000
Message-ID: <25114.c298232417@nixpkgs.nixlore.dev>
In-Reply-To: <25114@nixpkgs.nixlore.dev>
References: <25114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25114#issuecomment-298232417
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a whole bunch of other flags that are set. Why make these an explicit option?

If these two additional flags don't have a considerable impact on the closure size, then its fine to just add them. Users can always override the derivation.
