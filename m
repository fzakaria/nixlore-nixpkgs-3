From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quicksynergy: init at 0.9.0
Date: Tue, 12 Jan 2016 10:49:03 +0000
Message-ID: <12325.c170873259@nixpkgs.nixlore.dev>
In-Reply-To: <12325@nixpkgs.nixlore.dev>
References: <12325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12325#issuecomment-170873259
X-GitHub-Login: spinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, will change that.

few questions.
1. Is there any mechanism to throw an error when two the same names are "imported/inherited" to the namespace?
2. Is there any way to trace where the variable was imported from? (except grep :)
