From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.qtwebengine: reduce log output
Date: Sun, 15 Sep 2019 23:17:04 +0000
Message-ID: <68869.c531607750@nixpkgs.nixlore.dev>
In-Reply-To: <68869@nixpkgs.nixlore.dev>
References: <68869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68869#issuecomment-531607750
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace: I'll give it a go and measure the output size locally. I'm wondering though if it might make sense to leave out the "-Wno-expansion-to-defined" line from the other package; I briefly checked and it does not seem like `qtwebengine` is encountering these.
