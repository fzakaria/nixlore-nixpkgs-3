From: "lazka" <lazka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Help fix quodlibet! (Doesn't find icons)
Date: Fri, 10 May 2019 08:47:31 +0000
Message-ID: <61219.c491211884@nixpkgs.nixlore.dev>
In-Reply-To: <61219@nixpkgs.nixlore.dev>
References: <61219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61219#issuecomment-491211884
X-GitHub-Login: lazka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like librsvg is missing or the gdk-pixbuf svg loader it contains.
