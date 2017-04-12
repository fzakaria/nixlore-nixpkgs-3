From: "edanaher" <edanaher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 17.03: infinite recursion with dynamic mount points.
Date: Wed, 12 Apr 2017 13:25:33 +0000
Message-ID: <24570.c293574631@nixpkgs.nixlore.dev>
In-Reply-To: <24570@nixpkgs.nixlore.dev>
References: <24570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24570#issuecomment-293574631
X-GitHub-Login: edanaher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar Thank you for filling in the final details!  That makes a lot of sense, and I think actually explains one of my previous infinite loops that I could never figure out.  (Which, incidentally, I worked around with the same `let myConfig = ` solution you suggest; I'm embarrassed to have not thought about it in this case.)
