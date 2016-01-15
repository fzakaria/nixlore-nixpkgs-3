From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wrapFirefox renames
Date: Fri, 15 Jan 2016 14:16:07 +0000
Message-ID: <12299.c171971538@nixpkgs.nixlore.dev>
In-Reply-To: <12299@nixpkgs.nixlore.dev>
References: <12299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12299#issuecomment-171971538
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel No, you only install `firefox-with-plugins` if you want plugins, so it's perfectly discoverable. 

If you actually need `firefox-with-plugins` for HTML5 playback, that's a bug, and we should fix that instead. (I.e., the `firefox` base package should depend on gstreamer, which in fact it already does.)

@vcunat I agree.
