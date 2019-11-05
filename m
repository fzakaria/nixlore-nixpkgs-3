From: "deadloko" <deadloko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtcreator 4.9.1 -> 4.10.0
Date: Tue, 05 Nov 2019 02:05:08 +0000
Message-ID: <70573.c549630668@nixpkgs.nixlore.dev>
In-Reply-To: <70573@nixpkgs.nixlore.dev>
References: <70573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70573#issuecomment-549630668
X-GitHub-Login: deadloko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I know I'm sounding like a broken record but if the default value of `withClangPlugins` were false, we could add qtcreator to the (new to me) r-ryantm updater and get qtcreator to update itself more periodically. When I sent the PR 3 months back, it had been stale for a year...

Question is: will hydra build package with all options, or only default ones? Because of clang it will take about 1 hour to fully build clang + qtcreator, so it's not very user friendly. Personally, i think it's better to build ide with full functionality, especially core one like clang code model.
