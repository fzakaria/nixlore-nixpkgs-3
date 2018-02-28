From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Convert maintainer file entries to attributes, add github handles
Date: Wed, 28 Feb 2018 15:55:04 +0000
Message-ID: <36119.c369284586@nixpkgs.nixlore.dev>
In-Reply-To: <36119@nixpkgs.nixlore.dev>
References: <36119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36119#issuecomment-369284586
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's why I suggested merging #34842 first

The problem with that commit is that lots of github handles are simply wrong, because the maintainer names don’t translate. So we are going to mention lots of non-nixos people.
