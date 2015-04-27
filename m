From: "monocell" <monocell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] /run/mysqld now 0755 (instead 0700)
Date: Mon, 27 Apr 2015 09:57:19 +0000
Message-ID: <7482.c96588712@nixpkgs.nixlore.dev>
In-Reply-To: <7482@nixpkgs.nixlore.dev>
References: <7482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7482#issuecomment-96588712
X-GitHub-Login: monocell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that maybe we should change the order of directory creation as well. The pid dir by default is  `/run/mysqld`, so if they are created in the current order wouldn't `/run/mysqld` end up being 700 anyway?
