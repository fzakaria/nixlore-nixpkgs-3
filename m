From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Update versions
Date: Thu, 16 Apr 2015 09:58:23 +0000
Message-ID: <7402.c93696935@nixpkgs.nixlore.dev>
In-Reply-To: <7402@nixpkgs.nixlore.dev>
References: <7402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7402#issuecomment-93696935
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The dev build currently fails (https://headcounter.org/hydra/build/645529), and we might need to update gyp as well. Also, there is still that execve()-failure I introduced :unamused:. Will have a look at it tomorrow.
