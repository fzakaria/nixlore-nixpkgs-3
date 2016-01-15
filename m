From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] budgie-desktop: init at 10.2.2
Date: Fri, 15 Jan 2016 13:08:57 +0000
Message-ID: <12150.c171955435@nixpkgs.nixlore.dev>
In-Reply-To: <12150@nixpkgs.nixlore.dev>
References: <12150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12150#issuecomment-171955435
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes I got confused, `fetchurl` is the right one since `fetchFromGitHub` uses the GitHub archives that don't include submodules.
