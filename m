From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bzip2: 1.0.6 -> 1.0.8
Date: Sat, 29 Aug 2020 15:36:44 +0000
Message-ID: <65029.c683306222@nixpkgs.nixlore.dev>
In-Reply-To: <65029@nixpkgs.nixlore.dev>
References: <65029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65029#issuecomment-683306222
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have the CVE patches as far I checked, so indeed, there is no immediately need to upgrade. 

Going to the 1.1.x branch is I think an option, the lack of a release is not that big of a deal; all that is changed is the build system. The difficulty here is having cmake or meson available sufficiently early.
