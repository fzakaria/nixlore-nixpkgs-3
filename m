From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad: move docs to correct location
Date: Sun, 09 Jun 2019 09:37:04 +0000
Message-ID: <62442.r247395611@nixpkgs.nixlore.dev>
In-Reply-To: <62442@nixpkgs.nixlore.dev>
References: <62442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62442#pullrequestreview-247395611
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, putting the help files directly into root of the installation isn't very nice, as they will get symlinked into environments this way.  Isn't there some easy way of overriding the path that is searched for help files?
