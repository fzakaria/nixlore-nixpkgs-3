From: "SuprDewd" <SuprDewd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-play-music-desktop-player: init at 4.2.0
Date: Sat, 04 Mar 2017 18:15:54 +0000
Message-ID: <22554.c284169977@nixpkgs.nixlore.dev>
In-Reply-To: <22554@nixpkgs.nixlore.dev>
References: <22554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22554#issuecomment-284169977
X-GitHub-Login: SuprDewd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz Updated based on what you suggested, and also bumped version. From what I gather, the default fixup phase does not update interpreters or rpaths for executables (only does patchelf --shrink-rpath), so I don't think your last suggestion applies here (i.e. for prebuilt binaries).
