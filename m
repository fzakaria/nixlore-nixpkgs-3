From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pango: 1.43.0, backport CVE-2019-1010238 fix
Date: Tue, 22 Oct 2019 16:06:56 +0000
Message-ID: <71687.c545036164@nixpkgs.nixlore.dev>
In-Reply-To: <71687@nixpkgs.nixlore.dev>
References: <71687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71687#issuecomment-545036164
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested locally with inkscape, lilypond, pygtk and 1-2 small tools relying on pygtk, such as claws-mail.
