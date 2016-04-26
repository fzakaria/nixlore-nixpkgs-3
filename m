From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Use symlinkJoin for wrappers
Date: Tue, 26 Apr 2016 12:47:40 +0000
Message-ID: <15002.c214728578@nixpkgs.nixlore.dev>
In-Reply-To: <15002@nixpkgs.nixlore.dev>
References: <15002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15002#issuecomment-214728578
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested manually all the wrappers and checked our their contents -- they seem to behave the same. As this also fixes a package and seems a good cleanup, let's merge. Full disclosure: this is the last package I need to fix before all packages in my configuration finally build ^_^.
