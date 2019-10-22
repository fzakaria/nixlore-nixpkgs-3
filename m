From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lidarr: Add missing dependency chromaprint
Date: Tue, 22 Oct 2019 15:29:20 +0000
Message-ID: <71445.c545019244@nixpkgs.nixlore.dev>
In-Reply-To: <71445@nixpkgs.nixlore.dev>
References: <71445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71445#issuecomment-545019244
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing this afterwards: `makeWrapper` should rather be in `nativeBuildInputs`
