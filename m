From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add grafana, A Graphite & InfluxDB Dashboard and Graph Editor
Date: Mon, 26 May 2014 19:15:22 +0000
Message-ID: <2760.c44212060@nixpkgs.nixlore.dev>
In-Reply-To: <2760@nixpkgs.nixlore.dev>
References: <2760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2760#issuecomment-44212060
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, turns out that there's currently no other way, because npm2nix does not take devDependencies if generating from json file, which is sane default.
