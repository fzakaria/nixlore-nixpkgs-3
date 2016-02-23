From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPythonApplication: use new function for Python applications
Date: Tue, 23 Feb 2016 15:02:08 +0000
Message-ID: <13124.c187731189@nixpkgs.nixlore.dev>
In-Reply-To: <13124@nixpkgs.nixlore.dev>
References: <13124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13124#issuecomment-187731189
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having `namePrefix="";` inside `buildPythonApplication` is no problem. They can be removed later.
