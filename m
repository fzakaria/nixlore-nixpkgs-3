From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lxterminal: No GSettings schemas are installed on the system
Date: Thu, 18 Oct 2018 14:06:08 +0000
Message-ID: <48657.c431022270@nixpkgs.nixlore.dev>
In-Reply-To: <48657@nixpkgs.nixlore.dev>
References: <48657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48657#issuecomment-431022270
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, wrapping with `wrapGAppsHook` is the correct solution.
