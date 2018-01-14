From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bc: fix for cross
Date: Sun, 14 Jan 2018 05:29:39 +0000
Message-ID: <33478.c357489811@nixpkgs.nixlore.dev>
In-Reply-To: <33478@nixpkgs.nixlore.dev>
References: <33478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33478#issuecomment-357489811
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird, thanks for changing though! I'll take a look tomorrow or Monday. My only guess off hand is that turning the makeFlags into env var exports in preConfigure might help.
