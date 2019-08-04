From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gImageReader: 3.3.0 -> 3.3.1
Date: Sun, 04 Aug 2019 13:09:43 +0000
Message-ID: <65933.c518002679@nixpkgs.nixlore.dev>
In-Reply-To: <65933@nixpkgs.nixlore.dev>
References: <65933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65933#issuecomment-518002679
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that the  `openjpeg` dependency of `leptonica` is the problem on aarch64.
