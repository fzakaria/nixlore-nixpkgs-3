From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Application launcher menu is not updated
Date: Tue, 18 Dec 2018 21:36:43 +0000
Message-ID: <20776.c448379472@nixpkgs.nixlore.dev>
In-Reply-To: <20776@nixpkgs.nixlore.dev>
References: <20776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20776#issuecomment-448379472
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

providing a data point: Affected by this as well on 18.09.1676.7e88992a8c7 (Jellyfish), a `rm ~/.cache/ksycoca5_* -rf && kbuildsycoca5` fixed it so far for me.
Let's see how long that holds…
