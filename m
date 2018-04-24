From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtwebengine is not being built with proprietary codecs
Date: Tue, 24 Apr 2018 17:20:01 +0000
Message-ID: <36729.c384012307@nixpkgs.nixlore.dev>
In-Reply-To: <36729@nixpkgs.nixlore.dev>
References: <36729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36729#issuecomment-384012307
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok before we do this, can you confirm that proprietary codecs are built by other distros? I can't find any documentation of it so we might need to hide it behind "allowUnfree".
