From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get navi10 (RX 5700 XT) amdgpu working
Date: Tue, 03 Dec 2019 22:53:21 +0000
Message-ID: <68809.c561394029@nixpkgs.nixlore.dev>
In-Reply-To: <68809@nixpkgs.nixlore.dev>
References: <68809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68809#issuecomment-561394029
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fwiw I set `videoDrivers = []` and it works fine. the kernel should be smart enough to load the right driver (amdgpu).

I don't know if it was backported to 19.09, probably not, as there are many changes needed to make this work.
