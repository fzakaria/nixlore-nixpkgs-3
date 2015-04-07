From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: refactor, ffmpeg -> ffmpeg-full & add ffmpeg (minimal)
Date: Tue, 07 Apr 2015 15:00:19 +0000
Message-ID: <7160.c90597900@nixpkgs.nixlore.dev>
In-Reply-To: <7160@nixpkgs.nixlore.dev>
References: <7160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7160#issuecomment-90597900
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, the maintenance seems slightly simplified in comparison to the state before this PR (perhaps it's subjective, and git/hub doesn't show the diff well): there was one huge expression supporting all possible features on all versions. Both expressions are now simpler than the one before.
