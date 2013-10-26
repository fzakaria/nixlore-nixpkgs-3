From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update QtCreator to 2.8.1, add Qt 5.1.1 and QtSDK
Date: Sat, 26 Oct 2013 11:49:47 +0000
Message-ID: <1082.c27144754@nixpkgs.nixlore.dev>
In-Reply-To: <1082@nixpkgs.nixlore.dev>
References: <1082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1082#issuecomment-27144754
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Yes, you can see from the logs who works on it (I don't know about anyone else currently).
- Normally the main reason is not to rebuild too often. Now there's also mesa 9.1 -> 9.2 update, so a little testing should be done before, too (I don't expect any problems, and there should be many benefits in this bump).
- I'm all for setting up (tentative) plans. Only now I'm only a bit unsure about the official release plans -- @edolstra (or anyone else), can you shed light on this? Are non-bugfix-only updates like mesa suitable at this moment for master? Or the release plans on the whole... it would be good to know/arrange them.
