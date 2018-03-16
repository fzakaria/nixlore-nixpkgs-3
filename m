From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emscripten: 1.37.16 -> 1.37.34
Date: Fri, 16 Mar 2018 02:50:02 +0000
Message-ID: <35636.c373587439@nixpkgs.nixlore.dev>
In-Reply-To: <35636@nixpkgs.nixlore.dev>
References: <35636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35636#issuecomment-373587439
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a guess but maybe try setting 'hardeningDisable = [ "format" ]'
