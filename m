From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3[7,8]Packages.scipy fails to build on master
Date: Mon, 20 Apr 2020 23:23:00 +0000
Message-ID: <85637.c616861716@nixpkgs.nixlore.dev>
In-Reply-To: <85637@nixpkgs.nixlore.dev>
References: <85637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85637#issuecomment-616861716
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisected to #83888 merge https://github.com/NixOS/nixpkgs/commit/cdfda4b455d0d904428fd157fba323f131fe8f6f.
