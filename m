From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-x11 4.10 kernel patch url is borken
Date: Thu, 11 May 2017 13:11:58 +0000
Message-ID: <25702.c300784625@nixpkgs.nixlore.dev>
In-Reply-To: <25702@nixpkgs.nixlore.dev>
References: <25702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25702#issuecomment-300784625
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is probably because the latest version of the nvidia driver supports 4.10 without patches. #25698 should hopefully fix it simply because it won't need the patch anymore, although I didn't remove the reference in case someone does want to use the older driver.
