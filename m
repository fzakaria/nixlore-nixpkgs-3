From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kdepim: init at 16.04.2
Date: Mon, 27 Jun 2016 08:24:36 +0000
Message-ID: <16519.c228682900@nixpkgs.nixlore.dev>
In-Reply-To: <16519@nixpkgs.nixlore.dev>
References: <16519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16519#issuecomment-228682900
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes, continuing on #16537. Doing the whole kdepim in one go is very many packages and qtwebengine is required. While that is now enabled in master, it's still not working well. So I prefer to let people take a serious look at only the packages that do build fine. The downside is that, apart from akonadi, it is only libraries.
