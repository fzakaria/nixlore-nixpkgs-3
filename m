From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] masterpdfeditor: init at 4.2.70
Date: Thu, 02 Nov 2017 06:14:32 +0000
Message-ID: <27790.c341327561@nixpkgs.nixlore.dev>
In-Reply-To: <27790@nixpkgs.nixlore.dev>
References: <27790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27790#issuecomment-341327561
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is great for PDF forms indeed. However, `stamps/`, `templates/` etc. should go to `$out/opt/masterpdfeditor/`, not to `$out/bin/`. (For example, this is where `dropbox` and `vagrant` go.) Then `$out/opt/masterpdfeditor/masterpdfeditor4` should be symlinked into `$out/bin/`.
