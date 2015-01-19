From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add package MJPG-streamer
Date: Mon, 19 Jan 2015 13:56:21 +0000
Message-ID: <5532.c70495265@nixpkgs.nixlore.dev>
In-Reply-To: <5532@nixpkgs.nixlore.dev>
References: <5532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5532#issuecomment-70495265
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think disabling patchelf is wrong. You could patchelf in `postFixup` by retrieving the rpath, adding lib/plugins, and setting back the rpath.
