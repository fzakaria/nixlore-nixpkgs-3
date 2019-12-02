From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kde_applications: 19.08.1 -> 19.08.2
Date: Mon, 02 Dec 2019 22:32:47 +0000
Message-ID: <73172.c560768087@nixpkgs.nixlore.dev>
In-Reply-To: <73172@nixpkgs.nixlore.dev>
References: <73172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73172#issuecomment-560768087
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

spectacle fails to build. It's fixed on master with fda32e99e0d20e2d68ed47b15be31412982cac1c, so that should probably be backported as well.
