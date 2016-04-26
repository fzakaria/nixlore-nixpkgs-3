From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Use symlinkJoin for wrappers
Date: Tue, 26 Apr 2016 18:09:14 +0000
Message-ID: <15002.c214832501@nixpkgs.nixlore.dev>
In-Reply-To: <15002@nixpkgs.nixlore.dev>
References: <15002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15002#issuecomment-214832501
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because of a long-standing issue https://github.com/NixOS/nixpkgs/issues/4621 -- `symlinkJoin` happens to use `lndir` which does create all the directories, and is sufficient for needs of such wrappers. The `dwarf-therapist` package fix is just a side effect (see #14937).
