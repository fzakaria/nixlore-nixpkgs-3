From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtwebkit build is aborted because of log size
Date: Mon, 09 Sep 2019 18:43:47 +0000
Message-ID: <68341.c529613566@nixpkgs.nixlore.dev>
In-Reply-To: <68341@nixpkgs.nixlore.dev>
References: <68341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68341#issuecomment-529613566
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, in order to build messagekit, it starts building qtwebkit. But that then fails due to the log size limit. We should look into reducing the log size. Likely by reducing the verbosity.
