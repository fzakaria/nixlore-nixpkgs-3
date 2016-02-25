From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Security concern] display-managers/sddm uses some fork instead of main repo as source
Date: Thu, 25 Feb 2016 19:54:20 +0000
Message-ID: <13459.c188951443@nixpkgs.nixlore.dev>
In-Reply-To: <13459@nixpkgs.nixlore.dev>
References: <13459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13459#issuecomment-188951443
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It only downloads the patch https://github.com/benjarobin/sddm/commit/7d05362e3c7c5945ad85b0176771bc1c5a370598 from that repo (which is upstream PR https://github.com/sddm/sddm/pull/573). Do you think there is a problem with that patch?

Ping @ttuegel, @abbradar.
