From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] Updates gstreamer and plugins to 1.14.0
Date: Tue, 03 Apr 2018 20:22:56 +0000
Message-ID: <38149.c378384711@nixpkgs.nixlore.dev>
In-Reply-To: <38149@nixpkgs.nixlore.dev>
References: <38149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38149#issuecomment-378384711
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When trying to play a video in corebird:

> Could not create gtksink. Need gst-plugins-bad >= 1.6

Could you check the _Plugin and library moves_ section in the [1.14 release notes](https://gstreamer.freedesktop.org/releases/1.14/)?
