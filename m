From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gstreamer: wrap gst-{launch,inspect,typefind} with GST_PLUGIN_SYSTEM_PATH
Date: Wed, 21 Jan 2015 01:29:38 +0000
Message-ID: <5878.c70769093@nixpkgs.nixlore.dev>
In-Reply-To: <5878@nixpkgs.nixlore.dev>
References: <5878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5878#issuecomment-70769093
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So for non-NixOS, we don't set `GST_PLUGIN_SYSTEM_PATH`, but set `NIX_PROFILES` instead.
Do you intend to wrap all gstreamer releated applications this way?
If not, I'll be curious when gst-inspect tell I have that plugin, but applications can't use it.
