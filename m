From: "thufschmitt" <thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnucash: 2.4.15 -> 3.1-1
Date: Tue, 01 May 2018 13:55:20 +0000
Message-ID: <39616.c385676165@nixpkgs.nixlore.dev>
In-Reply-To: <39616@nixpkgs.nixlore.dev>
References: <39616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39616#issuecomment-385676165
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My bad for the tests, I though `doCheck = true` was the default so I just commented out the line. It indeed fails with `doCheck = true`.

I agree that this shouldn't block the merge as the tool itself runs fine
