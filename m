From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: remove unnecessary patch
Date: Sun, 08 Apr 2018 11:36:24 +0000
Message-ID: <38066.c379543298@nixpkgs.nixlore.dev>
In-Reply-To: <38066@nixpkgs.nixlore.dev>
References: <38066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38066#issuecomment-379543298
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AndersonTorres Yes, I now updated this pull request. It just removes an unnecessary part of the patch. It wouldn't have caused issues anymore on 3.21.0 because of an upstream fix, but it is unnecessary anyway so better to remove so it won't start causing issues at any later point and the nixpkgs codebase stays cleaner.
