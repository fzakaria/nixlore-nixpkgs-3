From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: localsend: Font rendering broken on aarch64 machines, may affect all flutter apps
Date: Fri, 25 Dec 2026 18:43:44 +0000
Message-ID: <573374.c8073743996@nixpkgs.nixlore.dev>
In-Reply-To: <573374@nixpkgs.nixlore.dev>
References: <573374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/573374#issuecomment-8073743996
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You simply `yq . pubspec.lock` on localsend's pubspec.lock
