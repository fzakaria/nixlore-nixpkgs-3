From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache: strip extra dirs.
Date: Wed, 20 Apr 2016 12:20:32 +0000
Message-ID: <14823.c212402777@nixpkgs.nixlore.dev>
In-Reply-To: <14823@nixpkgs.nixlore.dev>
References: <14823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14823#issuecomment-212402777
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Piping to /dev/null is not a good idea because it will hide actual error messages.
