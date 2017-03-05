From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guitarix: remove webkit, add compile flags
Date: Sun, 05 Mar 2017 20:45:40 +0000
Message-ID: <23455.r25155977@nixpkgs.nixlore.dev>
In-Reply-To: <23455@nixpkgs.nixlore.dev>
References: <23455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23455#pullrequestreview-25155977
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Seems OK to me, except that I'm convinced we should use ffmpeg instead of libav.  Both provide the libav* libs, and ffmpeg is certainly the preferred one generally.  Build log looks good to me with ffmpeg as well.
