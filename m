From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ranger: add video and pdf preview options
Date: Sat, 05 Oct 2019 11:29:30 +0000
Message-ID: <70432.r297787822@nixpkgs.nixlore.dev>
In-Reply-To: <70432@nixpkgs.nixlore.dev>
References: <70432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70432#pullrequestreview-297787822
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff seems fine overall. If the closure size impact is too high, we could also add two packages (e.g. `ranger` and `ranger-full`).

Apart from that I agree with @teto, the optional features should be moved to a wrapper for less rebuilds :)
