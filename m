From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luarocks: patch sw_vers and gcc
Date: Tue, 12 Feb 2019 02:43:08 +0000
Message-ID: <55580.c462591636@nixpkgs.nixlore.dev>
In-Reply-To: <55580@nixpkgs.nixlore.dev>
References: <55580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55580#issuecomment-462591636
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As for the changes themselves, when I looked in nixpkgs, some packages patch the path to sw_vers while others replace it with 10.10. Why did you choose the latter ?

Nevermind I just saw your answer on the other issue.

EDIT: ...and unzip is already in buildInputs... yeah false alert.
