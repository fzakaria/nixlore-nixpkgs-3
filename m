From: "rkoe" <rkoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mercurialFull: 4.9.1 -> 5.0
Date: Wed, 05 Jun 2019 07:38:51 +0000
Message-ID: <60993.c498973689@nixpkgs.nixlore.dev>
In-Reply-To: <60993@nixpkgs.nixlore.dev>
References: <60993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60993#issuecomment-498973689
X-GitHub-Login: rkoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please *always* update mercurial and tortoisehg together, and/or set the dependencies for tortoisehg to the appropriate mercurial version range.
Otherwise, each update to mercurial would again break tortoisehg -- as it is currently broken in NixOS 19.03.
