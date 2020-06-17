From: "justinlovinger" <justinlovinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fish does not tab complete man pages
Date: Wed, 17 Jun 2020 17:32:58 +0000
Message-ID: <76745.c645516617@nixpkgs.nixlore.dev>
In-Reply-To: <76745@nixpkgs.nixlore.dev>
References: <76745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76745#issuecomment-645516617
X-GitHub-Login: justinlovinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj I think that makes sense. Fish isn't fully functional without a working `apropos`, and enabling a program should allow it to work to the best of our ability.
