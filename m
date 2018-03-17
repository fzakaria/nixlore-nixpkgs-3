From: "laMudri" <laMudri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtwebengine is not being built with proprietary codecs
Date: Sat, 17 Mar 2018 01:15:49 +0000
Message-ID: <36729.c373882827@nixpkgs.nixlore.dev>
In-Reply-To: <36729@nixpkgs.nixlore.dev>
References: <36729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36729#issuecomment-373882827
X-GitHub-Login: laMudri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Where did you find out that the answer was to add `-- -proprietary-codecs`? I'm trying to understand, in particular, what the `--` does, because this solution feels like doing an injection attack inside our own code :-S. @ttuegel, do you happen to know this sort of stuff about qtmake?
