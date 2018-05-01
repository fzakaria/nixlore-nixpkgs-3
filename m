From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Remove uses of libOnly
Date: Tue, 01 May 2018 01:04:11 +0000
Message-ID: <39683.c385573624@nixpkgs.nixlore.dev>
In-Reply-To: <39683@nixpkgs.nixlore.dev>
References: <39683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39683#issuecomment-385573624
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ugh this bootstrapping stuff is no fun. These days I'm not sure why we don't use the corepkg fetchurl more.

When we redo bootstrapping to use the cross stuff, we can finally get rid of these derivations. Making them `*Boot` in the meantime like you did might help us keep track of them, shrug.
