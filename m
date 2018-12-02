From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scilab-bin: adding application launchers
Date: Sun, 02 Dec 2018 07:44:28 +0000
Message-ID: <51363.c443488339@nixpkgs.nixlore.dev>
In-Reply-To: <51363@nixpkgs.nixlore.dev>
References: <51363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51363#issuecomment-443488339
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would you mind moving `$out/opt/scilab-6.0.1/share/{appdata,locale,mime}` to `$out/share?` Though I'm not certain about `locale`. Possibly a separate commit too.
