From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjfx11: init at 11.0.3+1
Date: Thu, 20 Jun 2019 18:17:50 +0000
Message-ID: <63574.c504129897@nixpkgs.nixlore.dev>
In-Reply-To: <63574@nixpkgs.nixlore.dev>
References: <63574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63574#issuecomment-504129897
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nothing. @jb55 can you fix the checksum and then show me `find -L ./result -type f | xargs sha256sum`?

EDIT: that's for `openjfx11.deps`.
