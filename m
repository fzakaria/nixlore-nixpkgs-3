From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: elm fails to build on unstable
Date: Fri, 18 Mar 2016 23:19:37 +0000
Message-ID: <14028.c198580064@nixpkgs.nixlore.dev>
In-Reply-To: <14028@nixpkgs.nixlore.dev>
References: <14028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14028#issuecomment-198580064
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, it's not strongly "upstream" problem -- I think some dependency has updated and broken Elm, so they need to tighten upper bounds for a library that causes this. The problem is -- we don't know which one.
