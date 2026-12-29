From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] julia_113{,-bin}: 1.13.4 -> 1.13.6
Date: Tue, 29 Dec 2026 02:11:31 +0000
Message-ID: <600766.r6539069423@nixpkgs.nixlore.dev>
In-Reply-To: <600766@nixpkgs.nixlore.dev>
References: <600766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600766#pullrequestreview-6539069423
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking good, shall we add pkg-config conditionally to avoid the rebuild?
