From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glusterfs: 3.12.12 -> 4.0.0
Date: Thu, 15 Nov 2018 06:18:06 +0000
Message-ID: <49743.c438930662@nixpkgs.nixlore.dev>
In-Reply-To: <49743@nixpkgs.nixlore.dev>
References: <49743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49743#issuecomment-438930662
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why not jump to latest v4.x maintenance release (v4.1.5) then?

@c0bw3b Because I haven't tested that. The 4.0 version I have tested extensively, so I feel more confident in submitting that.

Glusterfs is difficult to upgrade in the sense that they call a lot of utilities (especially python and bash) at runtime for specific use cases, so if one doesn't test things in anger, one cannot really be sure that the point release doesn't break things, especially related to packaging.
