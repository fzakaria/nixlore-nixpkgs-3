From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] anbox: init at 2019-03-07
Date: Mon, 18 Mar 2019 08:32:00 +0000
Message-ID: <57826.c473815415@nixpkgs.nixlore.dev>
In-Reply-To: <57826@nixpkgs.nixlore.dev>
References: <57826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57826#issuecomment-473815415
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill Good point.  It requires a fair amount of patching in the cmake code but it's doable.  Upstream includes googletest as a cmake external project, which expects the googletest source code.
