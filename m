From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Avoid package attributes starting with a digit
Date: Tue, 16 Jan 2018 11:32:53 +0000
Message-ID: <33897.c357933250@nixpkgs.nixlore.dev>
In-Reply-To: <33897@nixpkgs.nixlore.dev>
References: <33897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33897#issuecomment-357933250
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The eye will adjust. Nix supports `-` in attribute names, and I don't think that `a-4-b` (an ID) should be parsed differently from `4-a-b` (currently a subtraction of `a-b` from 4).
