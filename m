From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dino: 2019-10-28 -> 0.1.0
Date: Thu, 30 Jan 2020 04:04:30 +0000
Message-ID: <78789.c580073512@nixpkgs.nixlore.dev>
In-Reply-To: <78789@nixpkgs.nixlore.dev>
References: <78789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78789#issuecomment-580073512
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Interestingly I didn't run into that about dialog issue. It just shows here.

Me too. It should not be necessary to list `librsvg` explicitly because even without it the resulting dino binary wrapper contains GDK_PIXBUF_MODULE_FILE=…librsvg….
