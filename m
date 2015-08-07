From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mupdf: desktop file fix
Date: Fri, 07 Aug 2015 06:44:40 +0000
Message-ID: <9152.c128613612@nixpkgs.nixlore.dev>
In-Reply-To: <9152@nixpkgs.nixlore.dev>
References: <9152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9152#issuecomment-128613612
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks ok. If `mupdf` is able to open multiple files, you can also use `%F`. If it can open urls, you can even pass `%U`. See http://standards.freedesktop.org/desktop-entry-spec/desktop-entry-spec-latest.html
