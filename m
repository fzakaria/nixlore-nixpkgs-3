From: "skrzyp" <skrzyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ahoviewer: init at 1.4.6
Date: Sun, 06 Mar 2016 12:40:35 +0000
Message-ID: <13667.c192884255@nixpkgs.nixlore.dev>
In-Reply-To: <13667@nixpkgs.nixlore.dev>
References: <13667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13667#issuecomment-192884255
X-GitHub-Login: skrzyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might work when I add `${gst_all_1.gst-plugins-base}` to `$PATH` via `makeWrapper` and ahoviewer itself can find them but can`t load them, when I tried to view some WebMs, any ideas?
