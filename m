From: "snglth" <snglth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flacon fails to run under Wayland session
Date: Fri, 27 Dec 2019 21:44:03 +0000
Message-ID: <76588.c569351032@nixpkgs.nixlore.dev>
In-Reply-To: <76588@nixpkgs.nixlore.dev>
References: <76588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76588#issuecomment-569351032
X-GitHub-Login: snglth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually I managed to get it to work by adding `wrapQtAppsHook` to nativeBuildInputs. It it the right way?
