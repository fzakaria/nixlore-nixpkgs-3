From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc: 3.0.1 -> 3.0.3
Date: Tue, 05 Jun 2018 18:02:52 +0000
Message-ID: <41483.c394804962@nixpkgs.nixlore.dev>
In-Reply-To: <41483@nixpkgs.nixlore.dev>
References: <41483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41483#issuecomment-394804962
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you check that the patch doesn't break the build when `withQt5 = false;` ? 
(Don't know if anyone does that but since the option exists, it should work.)
