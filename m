From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: 6.9.9-34 -> 6.9.10-68, fixing numerous CVEs
Date: Sun, 27 Oct 2019 00:33:35 +0000
Message-ID: <71099.c546651300@nixpkgs.nixlore.dev>
In-Reply-To: <71099@nixpkgs.nixlore.dev>
References: <71099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71099#issuecomment-546651300
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update broke the tests of the `gscan2pdf` package because of https://github.com/ImageMagick/ImageMagick/issues/1632 and https://github.com/ImageMagick/ImageMagick/issues/1636. The issue seems to be fixed in 6.9.10-69 and 7.0.9-0.

Would it be possible to have a new update and a backport for 19.09?
