From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cinnamon.xapps: init at 1.6.8
Date: Fri, 13 Dec 2019 23:31:39 +0000
Message-ID: <75138.c565649004@nixpkgs.nixlore.dev>
In-Reply-To: <75138@nixpkgs.nixlore.dev>
References: <75138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75138#issuecomment-565649004
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh, well, it's currently in buildinputs, which wouldn't get propagated anyway. If it's just needed for meson, then shouldn't that go in nativeBuildInputs?
