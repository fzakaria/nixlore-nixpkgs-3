From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Find a solution to distribute `mongodb` despite its license restrictions
Date: Sat, 18 Apr 2020 18:35:03 +0000
Message-ID: <83433.c615922739@nixpkgs.nixlore.dev>
In-Reply-To: <83433@nixpkgs.nixlore.dev>
References: <83433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83433#issuecomment-615922739
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am a little unclear on the licensing of `mongodb` 3.4.24. I downloaded the sources from https://fastdl.mongodb.org/src/mongodb-src-r3.4.24.tar.gz, and looking at the `README` it states:

>LICENSE
>
> Most MongoDB source files (src/mongo folder and below) are made available
> under the terms of the GNU Affero General Public License (GNU AGPLv3). See
> individual files for details.

compared to 3.6.13:

>LICENSE
>
> MongoDB is free and open-source. Versions released prior to October 16,
> 2018 are published under the AGPL. All versions released after October
> 16, 2018, including patch fixes for prior versions, are published under
> the Server Side Public License (SSPL) v1. See individual files for
> details.

These seem to contradict each other?

Also, when looking at individual files, the license header comment states AGPLv3 in version 3.4.24 and SSPLv1 in version 3.6.13. Does the statement "See individual files for details." give more weight to the license in each individual file?
