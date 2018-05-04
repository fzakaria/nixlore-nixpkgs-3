From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove old GStreamer
Date: Fri, 04 May 2018 18:51:20 +0000
Message-ID: <39975.c386699055@nixpkgs.nixlore.dev>
In-Reply-To: <39975@nixpkgs.nixlore.dev>
References: <39975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39975#issuecomment-386699055
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Renaming would be nice, I imagine using `pasthru.plugins` for better synchronization. `gst_all_0_10` should be removed altogether, though, not even Debian [supports it](https://packages.debian.org/sid/libgstreamer0.10-0) any more.
