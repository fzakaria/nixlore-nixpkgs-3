From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openscad: fix segmentation fault while rendering
Date: Mon, 21 Apr 2014 17:46:36 +0000
Message-ID: <2329.c40956934@nixpkgs.nixlore.dev>
In-Reply-To: <2329@nixpkgs.nixlore.dev>
References: <2329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2329#issuecomment-40956934
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing this because 1) the initial purpose of the PR has been solved by 88e531d8dc1d6002cf4b43ebd8c19fbfccc58ae6 and 2) the cgal update commit actually doesn't update the package (see $cgal/include/CGAL/version.h).
