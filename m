From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel security: set nx bit on module ro segments.
Date: Tue, 04 Nov 2014 09:37:25 +0000
Message-ID: <4757.c61614415@nixpkgs.nixlore.dev>
In-Reply-To: <4757@nixpkgs.nixlore.dev>
References: <4757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4757#issuecomment-61614415
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it interferes with stuff like dtrace or systemtap, I don't think it should be enabled by default.
