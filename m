From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Skype crashes when using qt4 built with gcc5.3. qt4-xml-patterns needs to be factored out. (was: Skype crash when starting in 16.03-beta)
Date: Wed, 27 Apr 2016 18:56:04 +0000
Message-ID: <14234.c215192730@nixpkgs.nixlore.dev>
In-Reply-To: <14234@nixpkgs.nixlore.dev>
References: <14234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14234#issuecomment-215192730
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reopening because while `clang` addresses the symptoms, it would be good to get to the root of the issue so that we can avoid having the extra build on Hydra

cc @edolstra
