From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssh: Toggling PasswordAuthentication via Match config doesn't work.
Date: Sun, 24 Jun 2018 15:12:06 +0000
Message-ID: <12867.c399763817@nixpkgs.nixlore.dev>
In-Reply-To: <12867@nixpkgs.nixlore.dev>
References: <12867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12867#issuecomment-399763817
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not to my knowledge. The workaround I found was to leave it globally on, but then use "Match !aquagon" to turn it back off for everyone else.
