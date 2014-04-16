From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide better defaults for packages with plugins or useful hints
Date: Wed, 16 Apr 2014 15:34:30 +0000
Message-ID: <2021.c40613730@nixpkgs.nixlore.dev>
In-Reply-To: <2021@nixpkgs.nixlore.dev>
References: <2021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2021#issuecomment-40613730
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about `package.flavor`. So all-packages is not cluttered with variants. The .flavor should be as simple as a passthru = { flavor1 = ...; flavor2 = ...; }. So you can still have `package` with default features, and `package.flavor` with different features.
