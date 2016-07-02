From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Amarok is unusable
Date: Sat, 02 Jul 2016 15:53:13 +0000
Message-ID: <15264.c230108391@nixpkgs.nixlore.dev>
In-Reply-To: <15264@nixpkgs.nixlore.dev>
References: <15264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15264#issuecomment-230108391
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"Sharing files" between outputs is perfectly fine, e.g. `out` depending on `lib` in this case. The main point in mariadb is currently to avoid the `bin/*` stuff in most closures, as it's ~130 MB (most likely due to upstream using static linking for them by default).
