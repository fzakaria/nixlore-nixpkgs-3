From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: container with privateNetwork fails to start if name is too long
Date: Sun, 11 Apr 2021 17:01:08 +0000
Message-ID: <38509.c817338840@nixpkgs.nixlore.dev>
In-Reply-To: <38509@nixpkgs.nixlore.dev>
References: <38509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38509#issuecomment-817338840
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@deliciouslytyped I've just checked and NixOS's containers-in-containers still work, it's only https://github.com/erikarvstedt/extra-container that, unfortunately, got broken in the process :-/
