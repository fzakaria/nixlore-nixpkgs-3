From: "retrry" <retrry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo: 0.9.0 -> 0.10.0 (homu-tmp)
Date: Sat, 28 May 2016 11:54:28 +0000
Message-ID: <15774.c222304777@nixpkgs.nixlore.dev>
In-Reply-To: <15774@nixpkgs.nixlore.dev>
References: <15774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15774#issuecomment-222304777
X-GitHub-Login: retrry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you test building of rust packages like rustfmt with nox-review? Last time I tried updating to 0.10 cargo version it broke our buildrustpackage function. https://github.com/NixOS/nixpkgs/issues/15767 and https://github.com/NixOS/nixpkgs/issues/11144#issuecomment-212079455
