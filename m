From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SML/NJ does not compile on Mac
Date: Thu, 02 Mar 2017 16:18:13 +0000
Message-ID: <16018.c283699703@nixpkgs.nixlore.dev>
In-Reply-To: <16018@nixpkgs.nixlore.dev>
References: <16018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16018#issuecomment-283699703
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well we explicitly filter out i386 because the tool that we use to "reexport" libSystems system seems to be working with one arch at a time. I was able to produce some subset of i386 symbols and glue them with x86_64 into one library, but I haven't completed adding all of them.
