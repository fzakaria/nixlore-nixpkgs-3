From: "lverns" <lverns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tor-browser: startup failure when running under KDM
Date: Mon, 16 Jan 2017 03:42:42 +0000
Message-ID: <20157.c272767442@nixpkgs.nixlore.dev>
In-Reply-To: <20157@nixpkgs.nixlore.dev>
References: <20157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20157#issuecomment-272767442
X-GitHub-Login: lverns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found a workaround [here](https://trac.torproject.org/projects/tor/ticket/1945). Running `XAUTHORITY="$HOME/.Xauthority" tor-browser` should work just fine.
