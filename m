From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdk-pixbuf: rename from gdk_pixbuf
Date: Wed, 22 May 2019 11:57:55 +0000
Message-ID: <61876.c494771789@nixpkgs.nixlore.dev>
In-Reply-To: <61876@nixpkgs.nixlore.dev>
References: <61876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61876#issuecomment-494771789
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cannot review at the moment but the main problem I had with this the last time I attempted this is that `gdk_pixbuf` appears in patches as a part of projects’ source code very often. And also since `gdk-pixbuf` is not a valid bash variable, we cannot use it in `substituteAll`.
