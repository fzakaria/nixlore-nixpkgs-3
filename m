From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve thunar/thunarx.
Date: Sun, 20 Sep 2015 16:10:57 +0000
Message-ID: <9908.c141803888@nixpkgs.nixlore.dev>
In-Reply-To: <9908@nixpkgs.nixlore.dev>
References: <9908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9908#issuecomment-141803888
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat: `xfce.thunar_archive_plugin` in its current incarnation does not work properly. For
some strange reason (mirror related?) it builds the volume manager plugin instead. I have
an upcoming pull request that fixes that (currently running here).
