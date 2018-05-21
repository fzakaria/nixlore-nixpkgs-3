From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Update Geary to 0.12.2 from master
Date: Mon, 21 May 2018 15:46:06 +0000
Message-ID: <40845.c390694410@nixpkgs.nixlore.dev>
In-Reply-To: <40845@nixpkgs.nixlore.dev>
References: <40845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40845#issuecomment-390694410
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you list the commits that went into the commit, like `cherry-pick -x` does it will probably be fine. But it is more of a question for someone invested in old NixOS, I would just remove GNOME from release branch and recommend people using it from unstable.
