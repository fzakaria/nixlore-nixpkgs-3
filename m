From: "zibaone" <zibaone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kodiPackages.sendtokodi: 0.9.924 -> 0.11.3
Date: Sat, 21 Nov 2026 08:04:00 +0000
Message-ID: <570970.c7059661136@nixpkgs.nixlore.dev>
In-Reply-To: <570970@nixpkgs.nixlore.dev>
References: <570970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570970#issuecomment-7059661136
X-GitHub-Login: zibaone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121080400.uRyXyKdN6pqSbEsyMPQeVZcXdAAGuqH32_BV4Uu3ysg@z>

Updated to 0.10.3 and addressed the review comments in two follow-up commits: `1755f5573` (0.10.0 -> 0.10.3) and `826b51b51` (review feedback). The only history change was adding the required `Assisted-by:` trailers; the trees are identical, so the review diff is unchanged. The 0.10.3 package builds; upstream tests: 380 passed, 1 skipped; headless E2E re-run on 0.10.3 (packaged yt-dlp, DASH 1080p, no runtime downloads). Details in the description.
