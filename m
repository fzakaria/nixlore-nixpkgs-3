From: "AudriusButkevicius" <AudriusButkevicius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing 0.11.25 -> 0.12.2
Date: Mon, 23 Nov 2015 17:37:33 +0000
Message-ID: <10952.c159006240@nixpkgs.nixlore.dev>
In-Reply-To: <10952@nixpkgs.nixlore.dev>
References: <10952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10952#issuecomment-159006240
X-GitHub-Login: AudriusButkevicius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you pointing GOPATH at Godeps?
If not, why? I wouldn't be surprised if it will fail to build at some point someone changes some API we are using.

If you are pointing it at godeps, you shouldn't have any issues regardless of the version
