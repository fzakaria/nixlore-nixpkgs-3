From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: platformio needs some cleanup
Date: Thu, 10 Jan 2019 22:42:40 +0000
Message-ID: <38571.c453283893@nixpkgs.nixlore.dev>
In-Reply-To: <38571@nixpkgs.nixlore.dev>
References: <38571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38571#issuecomment-453283893
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I might get away with patching platformio out of `install_requires` since it's only used as a binary, never imported: https://github.com/OttoWinter/esphomeyaml/blob/13eca6012d743ca559583af0c85607b0318572af/esphomeyaml/platformio_api.py#L15-L21
