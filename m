From: "barracuda156" <barracuda156@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (really) Package ibtool
Date: Fri, 11 Jul 2025 07:41:43 +0000
Message-ID: <39433.c3061060392@nixpkgs.nixlore.dev>
In-Reply-To: <39433@nixpkgs.nixlore.dev>
References: <39433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39433#issuecomment-3061060392
X-GitHub-Login: barracuda156
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@viraptor A typical issue which I face is that some projects (R GUI, for example) use a format of xibs which Xcode 3.2.6 cannot handle. I don’t think they would exclusively target some bleeding edge version of Xcode and may have a supposed range of supported systems from 10.10 up or about that (while I need at least 10.6).
