From: "samuel" <samuel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unison fails t build, citing 'Unbound value Gpointer.region_of_string' (nixOs 19.03)
Date: Thu, 13 Feb 2020 06:13:06 +0000
Message-ID: <61867.c585568927@nixpkgs.nixlore.dev>
In-Reply-To: <61867@nixpkgs.nixlore.dev>
References: <61867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61867#issuecomment-585568927
X-GitHub-Login: samuel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changing to region_of_string to region_of_bytes makes the build succeed. This issue has been fixed in latest master of unison 2 years ago, but there hasn't been a version released since then.
