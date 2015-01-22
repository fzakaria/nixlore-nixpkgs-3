From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gstreamer: wrap gst-{launch,inspect,typefind} with GST_PLUGIN_SYSTEM_PATH
Date: Thu, 22 Jan 2015 12:29:10 +0000
Message-ID: <5878.c71013498@nixpkgs.nixlore.dev>
In-Reply-To: <5878@nixpkgs.nixlore.dev>
References: <5878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5878#issuecomment-71013498
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, my bad, I'll be careful next time. @lethalman, @bjornfor 

Since most gstreamer based applicaitons are wrapped already,
I think set `GST_PLUGIN_SYSTEM_PATH_1_0` in NixOS won't make much difference
unless we unwrap them (or wrap in NIX_PROFILES way)?
