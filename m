From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing compiler paths
Date: Mon, 17 Jun 2019 12:55:48 +0000
Message-ID: <25637.c502670981@nixpkgs.nixlore.dev>
In-Reply-To: <25637@nixpkgs.nixlore.dev>
References: <25637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25637#issuecomment-502670981
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libffi was additionally missing from bcrypt buildInputs as well - fixed by #63326.
