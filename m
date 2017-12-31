From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxc: init at 2.2.3
Date: Sun, 31 Dec 2017 05:37:14 +0000
Message-ID: <33232.c354586439@nixpkgs.nixlore.dev>
In-Reply-To: <33232@nixpkgs.nixlore.dev>
References: <33232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33232#issuecomment-354586439
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`meta.description` should not have a period at the end.

Please configure your editor to delete whitespace at the ends of the lines.

I have fixed this and switched to building a shared library.

Is it important to package the older version 2.2.3 when the current is 4.0.3?
