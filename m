From: "ryantrinkle" <ryantrinkle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Blender segfaults on start
Date: Sun, 10 May 2020 15:26:00 +0000
Message-ID: <75868.c626344780@nixpkgs.nixlore.dev>
In-Reply-To: <75868@nixpkgs.nixlore.dev>
References: <75868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75868#issuecomment-626344780
X-GitHub-Login: ryantrinkle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jappeace For what it's worth: I encountered an issue that looked the same (i.e. missing `drmSyncobjTimelineSignal`) while running `ffplay` on a machine with `amdgpu`, and resolved it by upgrading to nixos-20.03.  Unfortunately, I didn't get any better understanding of what was happening, but perhaps this will help anyone seeing this issue figure it out!
