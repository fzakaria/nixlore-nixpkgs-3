From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: smartgithg: install_freedesktop_items.sh: Permission denied
Date: Tue, 05 Mar 2019 22:48:37 +0000
Message-ID: <56878.c469890371@nixpkgs.nixlore.dev>
In-Reply-To: <56878@nixpkgs.nixlore.dev>
References: <56878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56878#issuecomment-469890371
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll make a PR as soon as possible to fix this. I didn't realize substituteAll does not preserve the file permissions.
