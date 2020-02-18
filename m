From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] octave: Use qt5 and other improvements
Date: Tue, 18 Feb 2020 17:06:44 +0000
Message-ID: <79864.c587568541@nixpkgs.nixlore.dev>
In-Reply-To: <79864@nixpkgs.nixlore.dev>
References: <79864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79864#issuecomment-587568541
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oof, is there a reason why we need to use such an old version of sundials?

I couldn't get any other newer version of sundials to satisfy the `./configure` script - it always complains that ODEs will not work with the current sundials because the API got changed between 2.7.0 and any other newer version.

I honestly tried drilling into Octave's bug reports but I couldn't get a clear view as for the status of it, see https://savannah.gnu.org/search/?words=sundials&type_of_search=bugs&Search=Search&exact=1 . I'll glad to get some help regarding this if you'd care so much to insist.
