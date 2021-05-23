From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: atk fails to (cross-)compile
Date: Sun, 23 May 2021 12:33:25 +0000
Message-ID: <88959.c846556046@nixpkgs.nixlore.dev>
In-Reply-To: <88959@nixpkgs.nixlore.dev>
References: <88959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88959#issuecomment-846556046
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed by https://github.com/NixOS/nixpkgs/pull/123923 (but that does disable introspection).
