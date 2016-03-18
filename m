From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catfish: init at 1.4.1
Date: Fri, 18 Mar 2016 23:53:10 +0000
Message-ID: <14001.c198586415@nixpkgs.nixlore.dev>
In-Reply-To: <14001@nixpkgs.nixlore.dev>
References: <14001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14001#issuecomment-198586415
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Zeitgeist is an optional run time dependency for `catfish` and I have opted for omitting it. It seems that the `zeitgeist` package on the repository needs some refactoring to be detected by `catfish`, as the error persists after including `zeitgeist` in `propagatedBuildInputs`.
From the [Zeitgeist article on ArchWiki](https://wiki.archlinux.org/index.php/Zeitgeist):

> Zeitgeist is a service which logs user activities and events, anywhere from files opened to websites visited or conversations held via email and more. It makes this information readily available for other applications to use in the form of timelines and statistics.
> `catfish` can be used to browse or search for recent activity using the Zeitgeist engine.
