From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] corerad: init at v0.1.4
Date: Mon, 06 Jan 2020 21:48:55 +0000
Message-ID: <76825.c571329789@nixpkgs.nixlore.dev>
In-Reply-To: <76825@nixpkgs.nixlore.dev>
References: <76825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76825#issuecomment-571329789
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can't seem to figure out why my local system computes a different modSha256 than the builder

Most common cause is usually overlays which affect a dependency
