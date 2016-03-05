From: "skrzyp" <skrzyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ahoviewer: init at 1.4.6
Date: Sat, 05 Mar 2016 08:53:01 +0000
Message-ID: <13667.c192609213@nixpkgs.nixlore.dev>
In-Reply-To: <13667@nixpkgs.nixlore.dev>
References: <13667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13667#issuecomment-192609213
X-GitHub-Login: skrzyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, using `gst-plugins-base` actually solved this problem, without doing any other crazy hacks around search paths.

This project was also reported to run on Windows, and its complexity is not too far to not be built on other system with GTK and GStreamer available, so only doubts are for OSX.
