From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unixODBC drivers for sqlite seem to be broken
Date: Thu, 21 Nov 2019 00:52:20 +0000
Message-ID: <73258.c556693329@nixpkgs.nixlore.dev>
In-Reply-To: <73258@nixpkgs.nixlore.dev>
References: <73258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73258#issuecomment-556693329
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for looking into this further. Taking a quick look at the `odbc` `CMakeLists.txt` it makes me wonder if we're doing something wrong in our `libmysqlclient`...

I'll also make note that you should be able to use `fetchSubmodules = true;` instead of fetching the source yourself.
