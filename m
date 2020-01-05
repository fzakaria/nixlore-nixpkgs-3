From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add `pkgs.lib.encodeGNUCommandLine`
Date: Sun, 05 Jan 2020 13:12:45 +0000
Message-ID: <75539.c570911435@nixpkgs.nixlore.dev>
In-Reply-To: <75539@nixpkgs.nixlore.dev>
References: <75539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75539#issuecomment-570911435
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, the function returns a string. To be useful for structured attrs, it would have to return a list.
