From: "anna328p" <anna328p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hercules: init at 3.13 (attempt 2)
Date: Wed, 18 Mar 2020 08:19:45 +0000
Message-ID: <79069.c600485263@nixpkgs.nixlore.dev>
In-Reply-To: <79069@nixpkgs.nixlore.dev>
References: <79069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79069#issuecomment-600485263
X-GitHub-Login: anna328p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer This fails because the packages are served over HTTP and the CI doesn't want to fetch the HTTP source because it's in restricted mode
