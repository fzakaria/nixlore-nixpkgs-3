From: "exi" <exi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add ding the dictionary lookup
Date: Mon, 28 Dec 2015 21:33:48 +0000
Message-ID: <11989.c167662090@nixpkgs.nixlore.dev>
In-Reply-To: <11989@nixpkgs.nixlore.dev>
References: <11989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11989#issuecomment-167662090
X-GitHub-Login: exi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@globin the makeWrapper seems nice, i'll try to apply it. The rest of the style things too.

I still think that its unfortunate that we declare the dependencies in one line.
That makes addition/removal of dependencies really hard to read in diffs.
