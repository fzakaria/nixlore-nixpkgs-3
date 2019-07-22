From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helio-workstation: init at 2.2
Date: Mon, 22 Jul 2019 18:19:57 +0000
Message-ID: <65238.c513897187@nixpkgs.nixlore.dev>
In-Reply-To: <65238@nixpkgs.nixlore.dev>
References: <65238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65238#issuecomment-513897187
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Done. I replaced `mesa` back with `libGL`, because otherwise Helio doesn't compile.
