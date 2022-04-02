From: "sagikazarmark" <sagikazarmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 3rd party Kvantum themes not selectable
Date: Sat, 02 Apr 2022 12:40:54 +0000
Message-ID: <82769.c1086631850@nixpkgs.nixlore.dev>
In-Reply-To: <82769@nixpkgs.nixlore.dev>
References: <82769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82769#issuecomment-1086631850
X-GitHub-Login: sagikazarmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is a patch that adds XDG_DATA_DIRS support for theme lookup paths: https://github.com/sagikazarmark/Kvantum/commit/01989083f9ee75a013c2654e760efd0a1dea4a68

Would be nice to submit a PR upstream, but if you take a look at the code: it's just impenetrable. If time allows, I'll try to submit a PR making the code more maintainable and the  submit this patch (if the author agrees).
