From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Home directory for user root on Hydra/Linux seems to be /build
Date: Mon, 18 Sep 2017 09:28:07 +0000
Message-ID: <29443.c330169037@nixpkgs.nixlore.dev>
In-Reply-To: <29443@nixpkgs.nixlore.dev>
References: <29443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29443#issuecomment-330169037
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, builds should not make any assumption about the existence of user accounts or the location of their home directory.
