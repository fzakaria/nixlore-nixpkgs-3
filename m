From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg 3 by default
Date: Sun, 03 Jul 2016 13:23:10 +0000
Message-ID: <16632.c230153287@nixpkgs.nixlore.dev>
In-Reply-To: <16632@nixpkgs.nixlore.dev>
References: <16632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16632#issuecomment-230153287
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the meantime there's 3.1.1. Looking at http://abi-laboratory.pro/tracker/timeline/ffmpeg/, I think updating ffmpeg-3 in-place is unlikely to cause problems. (I'm rather uncertain about ABI, but API-compatibility is enough for us.)
