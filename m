From: "bb2020" <bb2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsmasq: Make unexpected resolvconf integration separately opt-in
Date: Tue, 18 Jan 2022 18:41:30 +0000
Message-ID: <67598.c1015709348@nixpkgs.nixlore.dev>
In-Reply-To: <67598@nixpkgs.nixlore.dev>
References: <67598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67598#issuecomment-1015709348
X-GitHub-Login: bb2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * It probably should not be enabled by default (while potentially useful, using dnsmasq with DHCP-supplied upstreams is not _that_ common a use-case).

This is actually what most users do; using `dnsmasq` as DNS cache for faster DNS resolving. Thus it should be enabled by default.
