From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] routino: init at 3.2
Date: Thu, 28 Sep 2017 17:41:48 +0000
Message-ID: <29755.c332910961@nixpkgs.nixlore.dev>
In-Reply-To: <29755@nixpkgs.nixlore.dev>
References: <29755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29755#issuecomment-332910961
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see this error too.

I had to change `installFlags` into `makeFlags`, otherwise it compiled the sources with `-DROUTINO_DATADIR=\"/usr/local/share/routino\"`. I'm going to merge this if you don't mind.
