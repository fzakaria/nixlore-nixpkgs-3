From: "Jerryx0709" <Jerryx0709@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vinegar: split with fhs wrapped version
Date: Fri, 18 Dec 2026 23:00:24 +0000
Message-ID: <604321.c7855770945@nixpkgs.nixlore.dev>
In-Reply-To: <604321@nixpkgs.nixlore.dev>
References: <604321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604321#issuecomment-7855770945
X-GitHub-Login: Jerryx0709
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218230024.eQNlLcLcwMKYPUSJr8Scw67DS9rcXbcG19OnVwYMkq0@z>

> I could add a suffix to those releases that should help in preventing the script from catching them, though I'm not sure what to use without overextending the tag length.

I think it might be just better in case to make a custom update script that skips pre-releases if that's the case. No need to worry
