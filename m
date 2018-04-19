From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notmuch: build with gmime2 for now
Date: Thu, 19 Apr 2018 11:52:28 +0000
Message-ID: <39146.c382706592@nixpkgs.nixlore.dev>
In-Reply-To: <39146@nixpkgs.nixlore.dev>
References: <39146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39146#issuecomment-382706592
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxij can you check if disabling tests as in https://github.com/flokli/notmuch/commit/f7dc4cf8958702d338763364281802e9487f2eaf keeps `notmuch show --decrypt` working?
