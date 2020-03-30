From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xow: init at 0.4
Date: Mon, 30 Mar 2020 01:10:28 +0000
Message-ID: <83732.c605733142@nixpkgs.nixlore.dev>
In-Reply-To: <83732@nixpkgs.nixlore.dev>
References: <83732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83732#issuecomment-605733142
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bindir in the service file still seems wrong to me? It should probably be based on the same DESTDIR as everything else.
