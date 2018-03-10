From: "jfrankenau" <jfrankenau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: add script infrastructure & convert script
Date: Sat, 10 Mar 2018 15:30:47 +0000
Message-ID: <14040.c372038409@nixpkgs.nixlore.dev>
In-Reply-To: <14040@nixpkgs.nixlore.dev>
References: <14040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14040#issuecomment-372038409
X-GitHub-Login: jfrankenau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch, do you happen to have an idea on how to use C plugins such as [mpv-mpris](https://github.com/hoyon/mpv-mpris) with the `scripts` attribute? Problem is that C plugins depend on (lib)mpv and thus a circular dependency arises. Is it necessary to extract `libmpv` into a separate derivation?
