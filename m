From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Add composeExtensions for composing extension functions
Date: Sat, 27 May 2017 23:32:21 +0000
Message-ID: <24716.c304482104@nixpkgs.nixlore.dev>
In-Reply-To: <24716@nixpkgs.nixlore.dev>
References: <24716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24716#issuecomment-304482104
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat on the contrary I rather do a fold1 with `composeExtensions` and fix with a `fixExtension = f: fix (f {})`.
