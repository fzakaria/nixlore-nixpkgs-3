From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: 2.8.5 -> 3.0
Date: Wed, 16 Mar 2016 23:37:21 +0000
Message-ID: <13977.c197606473@nixpkgs.nixlore.dev>
In-Reply-To: <13977@nixpkgs.nixlore.dev>
References: <13977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13977#issuecomment-197606473
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a heads up that there will be a bit of fallout with this ffmpeg update.  3.x introduces numerous API changes.  It still should be the default, but applications such as vlc & mixxx are tied to 2.x  at the moment.  I know there were others I came across, but I don't have a list. However most everything works with 3.x.
