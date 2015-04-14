From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DBIx::Class test failure
Date: Tue, 14 Apr 2015 16:50:17 +0000
Message-ID: <6837.c92975294@nixpkgs.nixlore.dev>
In-Reply-To: <6837@nixpkgs.nixlore.dev>
References: <6837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6837#issuecomment-92975294
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the second thought it would break developers' promise [1](https://github.com/dbsrgits/dbix-class/commit/cff17b977312a6ebe079049603df300397c030d9#diff-58187a4d7d12ff7fc918ce87cf96a42dL64), if we want to add workaround to master, maybe we should disable check phase instead.
