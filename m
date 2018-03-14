From: "cx405" <cx405@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gstreamer: Plugins are not found
Date: Wed, 14 Mar 2018 00:42:51 +0000
Message-ID: <10559.c372866822@nixpkgs.nixlore.dev>
In-Reply-To: <10559@nixpkgs.nixlore.dev>
References: <10559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10559#issuecomment-372866822
X-GitHub-Login: cx405
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have same thing here, 17.09.

gst-play-1.0 foo
Failed to create 'playbin' element. Check your GStreamer installation.

I am also affected by this bug: #27050, which was closed but the problem still happening.

I noticed that most people with this bug have 2+ soundcards. Does it apply here? I am so frustrated that I am thinking about going gentoo..
