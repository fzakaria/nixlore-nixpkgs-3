From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove old GStreamer
Date: Fri, 04 May 2018 18:16:44 +0000
Message-ID: <39975.c386689922@nixpkgs.nixlore.dev>
In-Reply-To: <39975@nixpkgs.nixlore.dev>
References: <39975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39975#issuecomment-386689922
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a little unrelated - but it would be nice to get a cleaner name for gstreamer. IMO ```gst_all_1``` is a little unintuitive. Something like just ```gstreamer``` and ```gstreamerPlugins``` makes more sense to me. May need to have a legacy ```gst_all_0_10``` for those that break with newer gstreamer.
