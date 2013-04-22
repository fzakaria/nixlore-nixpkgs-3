From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Merging gstreamer-1.0 branch?
Date: Mon, 22 Apr 2013 18:05:44 +0000
Message-ID: <479.c16809003@nixpkgs.nixlore.dev>
In-Reply-To: <479@nixpkgs.nixlore.dev>
References: <479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479#issuecomment-16809003
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree we should upgrade it. This affects lots of packages (e.g. through qt4), so perhaps it will be best merged at once with x-updates to minimize massive hash changes in master.

I mostly use ffmpeg-based programs, but I can test it on some files. For me the whole-system testing would probably be easier if we merged it into x-updates (they're hopefully mostly independent changes). What do you think?
