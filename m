From: "pltanton" <pltanton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package request: howdy Windows Hello face recognition on linux
Date: Sun, 19 Sep 2021 19:05:14 +0000
Message-ID: <76928.c922521101@nixpkgs.nixlore.dev>
In-Reply-To: <76928@nixpkgs.nixlore.dev>
References: <76928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76928#issuecomment-922521101
X-GitHub-Login: pltanton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think Howdy is implementing the depth-sensing that is required for that to work -- the README itself for the project says it can be fooled with a photo.

At least it use IR backlight on my setup, and it requires https://github.com/EmixamPP/linux-enable-ir-emitter this to work
