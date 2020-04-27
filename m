From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Meson no longer able to pick up Boost
Date: Mon, 27 Apr 2020 14:47:59 +0000
Message-ID: <86131.c620034151@nixpkgs.nixlore.dev>
In-Reply-To: <86131@nixpkgs.nixlore.dev>
References: <86131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86131#issuecomment-620034151
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, looks like it touched boost: https://github.com/mesonbuild/meson/compare/0.53...0.54.0
And https://github.com/mesonbuild/meson/compare/0.54.0...0.54.1 did too so maybe we just need to update.
