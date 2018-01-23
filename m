From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Prometheus 2.x support for 18.03
Date: Tue, 23 Jan 2018 07:51:40 +0000
Message-ID: <34166.c359705024@nixpkgs.nixlore.dev>
In-Reply-To: <34166@nixpkgs.nixlore.dev>
References: <34166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34166#issuecomment-359705024
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another possibility would be to implement the possibility to run both in parallel like suggested [here](https://prometheus.io/docs/prometheus/2.1/migration/#storage). But I'm not sure if this is worth the effort and doesn't cause more confusion than it helps.
