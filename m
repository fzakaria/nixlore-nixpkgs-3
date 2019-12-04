From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tensorflow-bin build fails
Date: Wed, 04 Dec 2019 22:14:06 +0000
Message-ID: <73703.c561863562@nixpkgs.nixlore.dev>
In-Reply-To: <73703@nixpkgs.nixlore.dev>
References: <73703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73703#issuecomment-561863562
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably, I think hydra doesn't build unfree packages. Its unfortunate that cuda support has to be present at compiletime and can't just be detected at runtime. Maybe there's some way to achieve that.
