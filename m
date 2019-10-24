From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Python: add hook to check against dependencies in a requirements.txt file
Date: Thu, 24 Oct 2019 16:43:37 +0000
Message-ID: <71908.c546004015@nixpkgs.nixlore.dev>
In-Reply-To: <71908@nixpkgs.nixlore.dev>
References: <71908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71908#issuecomment-546004015
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not sure how i feel about this, I've seen a lot of cases where people just do `pip freeze > requirements.txt` as a way to ensure everyone has exactly the same packages.

As far as i understand, a requirements.txt is aimed more at being a system (many project) construct rather than a per-package construct
