From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: 17.03.0 -> 17.03.1
Date: Tue, 04 Apr 2017 18:16:17 +0000
Message-ID: <24619.c291586760@nixpkgs.nixlore.dev>
In-Reply-To: <24619@nixpkgs.nixlore.dev>
References: <24619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24619#issuecomment-291586760
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vdemeester yeah yeah, so when 17.04 comes out, we add `docker-edge = docker_17_04` to `all-packages`. I just can't add that right now because there is no 17.04 release.

So if you install `docker-edge`, you always get latest. You install `docker`, you get whatever is the current stable.
