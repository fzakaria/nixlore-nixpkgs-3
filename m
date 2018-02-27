From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_kicad_=E2=80=94_build_error?=
Date: Tue, 27 Feb 2018 17:58:06 +0000
Message-ID: <35836.c368968508@nixpkgs.nixlore.dev>
In-Reply-To: <35836@nixpkgs.nixlore.dev>
References: <35836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35836#issuecomment-368968508
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think "internal compiler error: Segmentation fault" is Linux killing the compiler due to OOM. Kicad builds for me on recent master (79a7f9524c9c7638cee213c67d88d3edba88bd38) and release-17.09 (c5bc83b503dfb29eb27c1deb0268f15c1858e7ce). 

(Perhaps you got it working after the reboot due to less memory being in use by other processes, than when the system had been running for a while?)
