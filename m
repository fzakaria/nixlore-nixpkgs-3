From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide better defaults for packages with plugins or useful hints
Date: Wed, 16 Apr 2014 16:41:28 +0000
Message-ID: <2021.c40622144@nixpkgs.nixlore.dev>
In-Reply-To: <2021@nixpkgs.nixlore.dev>
References: <2021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2021#issuecomment-40622144
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kirelagin That's what `callPackage` is for, uses `makeOverridable` by default.
