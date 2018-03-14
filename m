From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update fontconfig and freetype
Date: Wed, 14 Mar 2018 17:18:02 +0000
Message-ID: <36371.c373103872@nixpkgs.nixlore.dev>
In-Reply-To: <36371@nixpkgs.nixlore.dev>
References: <36371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36371#issuecomment-373103872
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Ah, got it. It seems `gperf` is updated very rarely though -- the last update was in January 2017 and before that in February 2009. It also doesn't depend on anything so I'm inclined to just use it.
