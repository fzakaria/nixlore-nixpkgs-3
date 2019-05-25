From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] addOpenGLRunpath: only apply to ELF files
Date: Sat, 25 May 2019 08:09:25 +0000
Message-ID: <61973.c495883239@nixpkgs.nixlore.dev>
In-Reply-To: <61973@nixpkgs.nixlore.dev>
References: <61973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61973#issuecomment-495883239
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, yes, that happens because these files don't exist - thanks for the fix!. Also, TIL `libglvnd` builds on Darwin - what purpose does it serve there?
