From: "sorpaas" <sorpaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Racket package improvements
Date: Mon, 21 Nov 2016 07:27:32 +0000
Message-ID: <12611.c261862944@nixpkgs.nixlore.dev>
In-Reply-To: <12611@nixpkgs.nixlore.dev>
References: <12611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12611#issuecomment-261862944
X-GitHub-Login: sorpaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those that suffer from the same error, `(racket.override { disableDocs = false; })` worked for me.
