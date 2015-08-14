From: "retrry" <retrry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gstreamer-1 does not honor /etc/asound.conf; potentially breaking audio for machines with more than one sound card
Date: Fri, 14 Aug 2015 13:51:40 +0000
Message-ID: <9247.c131111485@nixpkgs.nixlore.dev>
In-Reply-To: <9247@nixpkgs.nixlore.dev>
References: <9247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9247#issuecomment-131111485
X-GitHub-Login: retrry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I saw that @wkennington already switched Firefox to gstreamer-1 with https://github.com/NixOS/nixpkgs/commit/f6c1004b2a64138f84bb03c9bf473151adfa50dd commit. I do think that after that update I can't play h264 video from Youtube with Firefox (but I didn't test older version to be sure)
