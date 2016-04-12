From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wine-wow-*-staging fails to build
Date: Tue, 12 Apr 2016 16:45:05 +0000
Message-ID: <14627.c209001759@nixpkgs.nixlore.dev>
In-Reply-To: <14627@nixpkgs.nixlore.dev>
References: <14627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14627#issuecomment-209001759
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found the bug: https://bugzilla.suse.com/show_bug.cgi?id=966220
And corresponding compiler bug: https://gcc.gnu.org/bugzilla/show_bug.cgi?id=69140
