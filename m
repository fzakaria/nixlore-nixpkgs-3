From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerd fails to find containerd
Date: Sun, 11 Nov 2018 00:28:21 +0000
Message-ID: <50170.c437633032@nixpkgs.nixlore.dev>
In-Reply-To: <50170@nixpkgs.nixlore.dev>
References: <50170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50170#issuecomment-437633032
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed this issue with 68c3e5f38bc I believe.

I have no idea how using an "external" containerd would impact Docker stability, especially if it differs from the exactly versions (sometimes commits) they expect.
