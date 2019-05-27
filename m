From: "ArdaXi" <ArdaXi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prusa-slicer: renamed from slic3r-prusa3d and updated 1.41.3 -> 2.0.0
Date: Mon, 27 May 2019 19:24:33 +0000
Message-ID: <55475.c496290322@nixpkgs.nixlore.dev>
In-Reply-To: <55475@nixpkgs.nixlore.dev>
References: <55475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55475#issuecomment-496290322
X-GitHub-Login: ArdaXi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On a hunch I updated wxWidgets to 3.1.2 and the issue disappeared as well. It might be worth upgrading wxWidgets, considering 3.1.2 came out in December, then this package can be built against 3.1 as well.
