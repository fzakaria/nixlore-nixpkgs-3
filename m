From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking version on the channel
Date: Thu, 05 Mar 2015 14:00:32 +0000
Message-ID: <3609.c77367769@nixpkgs.nixlore.dev>
In-Reply-To: <3609@nixpkgs.nixlore.dev>
References: <3609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3609#issuecomment-77367769
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti: tags are assumed not to move. Branches are assumed to move in a fast-forward manner, which is this use case. (Of course, you can force breaking both assumptions, but it won't behave nicely when pushing/pulling to other repos.)
