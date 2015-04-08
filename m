From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: refactor, ffmpeg -> ffmpeg-full & add ffmpeg (minimal)
Date: Wed, 08 Apr 2015 09:27:53 +0000
Message-ID: <7160.c90859734@nixpkgs.nixlore.dev>
In-Reply-To: <7160@nixpkgs.nixlore.dev>
References: <7160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7160#issuecomment-90859734
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:-) in the meantime I checked it doesn't pull Qt (not even in build-time closure). Jack seems rather small in comparison to many other dependencies. IMO much more will be gained by #7117 techniques which should mainly get rid of development stuff (e.g. now we have libtool in closure and many others).
