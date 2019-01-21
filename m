From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] SRT support for gstreamer
Date: Mon, 21 Jan 2019 17:45:41 +0000
Message-ID: <54380.c456153032@nixpkgs.nixlore.dev>
In-Reply-To: <54380@nixpkgs.nixlore.dev>
References: <54380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54380#issuecomment-456153032
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     * I cannot reproduce the pipeline crash on account of not having a webcam on this device:

@jtojnar Reproducing the crash requires running the code from #54398; I have debugged that and filed problem and solution upstream: https://gitlab.freedesktop.org/gstreamer/gst-plugins-bad/issues/874

>     * which did not fail but I was not able to play it:

I too haven't figured out how to actually run this thing yet; I'll post here once I have.
