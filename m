From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: procps-ng 3.3.13 source changed?
Date: Thu, 19 Apr 2018 18:09:13 +0000
Message-ID: <39154.c382829913@nixpkgs.nixlore.dev>
In-Reply-To: <39154@nixpkgs.nixlore.dev>
References: <39154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39154#issuecomment-382829913
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ref=${rev}` looks weird.
I just set  `rev = "2fc2427ed374f96a5079e4b8b4a6d36192c873ac";` to pin the commit, and got the hash `0l2xfm3vr8qpzvdnkcvmfj1rdw6lxx840zw9vp0z9f008y5fc31g` as well.
