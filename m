From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackett: 0.11.751 -> 0.11.817
Date: Tue, 22 Oct 2019 07:58:06 +0000
Message-ID: <71620.c544847348@nixpkgs.nixlore.dev>
In-Reply-To: <71620@nixpkgs.nixlore.dev>
References: <71620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71620#issuecomment-544847348
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that the package is building for aarch64-linux, but the file is a binary built for x86_64-linux. I will make a pull request with a conditional that check the architecture.
