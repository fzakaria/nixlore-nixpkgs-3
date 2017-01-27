From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS EBS AMI has a default root filesystem size that's uncomfortably small
Date: Fri, 27 Jan 2017 19:48:06 +0000
Message-ID: <22211.c275757144@nixpkgs.nixlore.dev>
In-Reply-To: <22211@nixpkgs.nixlore.dev>
References: <22211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22211#issuecomment-275757144
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, that was the issue: apparently you cannot decrease the size in the default mapping, only increase it (https://github.com/NixOS/nixpkgs/issues/15148#issuecomment-216244936). I may have been wrong though.
