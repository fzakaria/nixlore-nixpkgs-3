From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] gxi: init at 0.5.5
Date: Mon, 18 Mar 2019 21:11:05 +0000
Message-ID: <57878.c474102717@nixpkgs.nixlore.dev>
In-Reply-To: <57878@nixpkgs.nixlore.dev>
References: <57878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57878#issuecomment-474102717
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, looks like `DESTDIR=$out` was not correct after all, fixing...
