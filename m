From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GlusterFS python tools all have import errors
Date: Fri, 19 May 2017 13:55:14 +0000
Message-ID: <25620.c302709292@nixpkgs.nixlore.dev>
In-Reply-To: <25620@nixpkgs.nixlore.dev>
References: <25620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25620#issuecomment-302709292
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I found another issue that makes stuff fail at runtime, and it solution. Will update PR tomorrow.

`gluster checks presence of version too late` - https://bugzilla.redhat.com/show_bug.cgi?id=1452705
