From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glibc: C.UTF-8 locales
Date: Tue, 22 Jan 2019 23:16:02 +0000
Message-ID: <54485.c456601041@nixpkgs.nixlore.dev>
In-Reply-To: <54485@nixpkgs.nixlore.dev>
References: <54485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54485#issuecomment-456601041
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer inside of nixpkgs we can get rid of `glibcLocales` for the most part. For NixOS we want to support more locales also for some images it would be nice if we can drop it i.e. containers, flatpak images or netboot installation in favor of C.UTF-8. Maybe we can even default our installation image to it?
