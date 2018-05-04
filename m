From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simplescreenrecorder: port to qt5
Date: Fri, 04 May 2018 20:02:50 +0000
Message-ID: <39974.c386717869@nixpkgs.nixlore.dev>
In-Reply-To: <39974@nixpkgs.nixlore.dev>
References: <39974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39974#issuecomment-386717869
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works fine here. As far as Hydra logs go, this package never built on aarch64, so why don't we restrict it to x86_64-linux ?
