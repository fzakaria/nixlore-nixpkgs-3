From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ladybird: 0-unstable-2026-11-01 -> 2026.51.1
Date: Thu, 03 Dec 2026 15:21:41 +0000
Message-ID: <584562.c7383010229@nixpkgs.nixlore.dev>
In-Reply-To: <584562@nixpkgs.nixlore.dev>
References: <584562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584562#issuecomment-7383010229
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261203152141.Z4exhGGzsQO5F-AISRYIZkIiVaildBkHZF4j4NDHu98@z>

In `2026.49.0` it errors on Darwin due to having 2 separate sub-directories with the same name just different cases for the first letter as seen before. Issue has been opened: https://github.com/LadybirdBrowser/ladybird/issues/16932
