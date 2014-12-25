From: "MP2E" <MP2E@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromiumWrapper : Flash not found, garbage collected?
Date: Thu, 25 Dec 2014 09:33:03 +0000
Message-ID: <5355.c68095911@nixpkgs.nixlore.dev>
In-Reply-To: <5355@nixpkgs.nixlore.dev>
References: <5355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5355#issuecomment-68095911
X-GitHub-Login: MP2E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, just got this bug again. It's easy enough to work around, you just rebuild, however the bug will occur every time you run 'nix-collect-garbage -d'! I'm not sure what's going on here...
