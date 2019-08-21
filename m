From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: doCheck: add the special case of 'buildPython*'
Date: Wed, 21 Aug 2019 07:32:20 +0000
Message-ID: <55541.c523334917@nixpkgs.nixlore.dev>
In-Reply-To: <55541@nixpkgs.nixlore.dev>
References: <55541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55541#issuecomment-523334917
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR resulted in a dead tie.

My point was that when you troubleshoot and refer to documentation - there is nothing mentioned in there `doCheck`, but there is a special case for `doCheck` that is hidden in `buildPython*` documentation. So I wanted to cross-mention the special case.

The maintainer point is that it is a `buildPython*` question, so documentation stayed in place.
