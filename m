From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: support phases with buildCommand?
Date: Tue, 20 Aug 2019 21:34:24 +0000
Message-ID: <66826.c523204150@nixpkgs.nixlore.dev>
In-Reply-To: <66826@nixpkgs.nixlore.dev>
References: <66826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66826#issuecomment-523204150
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that there would be not many use cases with this and perhaps changing/ adding a new trivial builder would be a better idea than causing a mass rebuild.

Further my understanding was that `buildCommand` was to be used to override the entire build process, hence why it ignores phases
