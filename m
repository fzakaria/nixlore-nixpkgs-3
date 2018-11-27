From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv4: init at 4.0.0
Date: Tue, 27 Nov 2018 21:38:49 +0000
Message-ID: <51027.c442226905@nixpkgs.nixlore.dev>
In-Reply-To: <51027@nixpkgs.nixlore.dev>
References: <51027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51027#issuecomment-442226905
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for the link, I only looked at the documentation :)

Does this result in building issues as well? In case this applies for OpenCV 4 as well, we could either comment the relevant parts out and wait for an upstream fix or add a warning during evaluatin (e.g. with `builtins.trace` that the Python bindings are currently broken).
