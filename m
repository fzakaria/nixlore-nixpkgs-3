From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package request: howdy Windows Hello face recognition on linux
Date: Mon, 17 Oct 2022 17:30:43 +0000
Message-ID: <76928.c1281211566@nixpkgs.nixlore.dev>
In-Reply-To: <76928@nixpkgs.nixlore.dev>
References: <76928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76928#issuecomment-1281211566
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've taken the sources from @LEXUGE and @Th0rgal and have updated everything. What I haven't figured out yet is how to make PAM aware of the existence of Howdy. I might've set the wrong rule in the howdy module.

Anyway, if anyone wants to check my work (or help me debug the PAM issue), the sources are here: https://github.com/fufexan/dotfiles/commit/8f1aa3c789e07268a110b768d13e894aa814e081
