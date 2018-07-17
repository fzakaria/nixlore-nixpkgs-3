From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] st: add derivation flags to enable some official patches
Date: Tue, 17 Jul 2018 23:43:55 +0000
Message-ID: <43579.c405762537@nixpkgs.nixlore.dev>
In-Reply-To: <43579@nixpkgs.nixlore.dev>
References: <43579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43579#issuecomment-405762537
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have mixed feelings about this. There are a ton of patches to st and it might not make sense to add all of them.

Currently you should be able to override this in an overlay. Maybe we just need documentation explaining how to do this with st?
