From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "Print Test Page" in GNOME results in error
Date: Fri, 26 Aug 2016 06:32:58 +0000
Message-ID: <17990.c242641740@nixpkgs.nixlore.dev>
In-Reply-To: <17990@nixpkgs.nixlore.dev>
References: <17990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17990#issuecomment-242641740
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the `testprint` file it's looking for comes from the `cups-filters` package. Should we make it compile time or runtime dependency? cc @abbradar (has done lots of printing stuff lately, AFAIR).
