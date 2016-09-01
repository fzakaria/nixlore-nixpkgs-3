From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.gdal broken on x86_64-darwin
Date: Thu, 01 Sep 2016 16:07:27 +0000
Message-ID: <18194.c244128801@nixpkgs.nixlore.dev>
In-Reply-To: <18194@nixpkgs.nixlore.dev>
References: <18194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18194#issuecomment-244128801
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems like its been like that for a long time. The question I think is more, how come `ansible` depends on `gdal`? Perhaps through `django`? cc @lancelotsix
