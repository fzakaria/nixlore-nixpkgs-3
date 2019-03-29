From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postgresql: Move socket dir to /run/postgresql
Date: Fri, 29 Mar 2019 15:58:15 +0000
Message-ID: <57677.c478051998@nixpkgs.nixlore.dev>
In-Reply-To: <57677@nixpkgs.nixlore.dev>
References: <57677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57677#issuecomment-478051998
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wait, I don't get it - the hydra module already uses the postgresql module, and this one should set up `/run/postgresql` through `RuntimeDirectory = "postgresql"`…
