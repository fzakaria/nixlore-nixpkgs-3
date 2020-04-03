From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xonotic: use svg icons
Date: Fri, 03 Apr 2020 07:25:23 +0000
Message-ID: <84162.c608275277@nixpkgs.nixlore.dev>
In-Reply-To: <84162@nixpkgs.nixlore.dev>
References: <84162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84162#issuecomment-608275277
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I now completely rewrote my PR. Now it's very minor but I thought I offer it anyway. It uses SVG icons instead of raster ones and adds `Shooter` to desktop entry categories. I checked `Shooter` is a real valid sub-category in the specification: https://specifications.freedesktop.org/menu-spec/latest/apas02.html
