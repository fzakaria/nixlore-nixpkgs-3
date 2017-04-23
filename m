From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] display-manager: fix argument handling of sddm
Date: Sun, 23 Apr 2017 03:27:36 +0000
Message-ID: <23264.c296416975@nixpkgs.nixlore.dev>
In-Reply-To: <23264@nixpkgs.nixlore.dev>
References: <23264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23264#issuecomment-296416975
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just noticed that we're actually using the wrong quoting within our desktop entry files.

#25138 should fix that (but in order to test this I need to fix my other bug first). This might fix this SDDM issue as well.
