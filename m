From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] tree-wide: use systemctl of running system
Date: Thu, 21 May 2020 08:57:27 +0000
Message-ID: <88492.c631971028@nixpkgs.nixlore.dev>
In-Reply-To: <88492@nixpkgs.nixlore.dev>
References: <88492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88492#issuecomment-631971028
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes a bunch of things depend on the filesystem layout of NixOS. If we want to say "use the ambient systemctl", would it not be reasonable to just take it from `PATH` and have it be a true runtime dependency?
